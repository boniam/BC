#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532629 "Payment Voucher Staff"
{
    PageType = Card;
    SourceTable = "Payments Header Board";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Transaction No."; Rec."Transaction No.")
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
                field("Allocated Amount"; Rec."Allocated Amount")
                {
                    ApplicationArea = All;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Posted By"; Rec."Posted By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("File Location"; Rec."File Location")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
            part(Control1000000013; "Payment Sub Form Staff")
            {
                SubPageLink = "Document No" = field("Transaction No.");
            }
        }
        area(factboxes)
        {
            part(Control18; "Payment Line FactBox")
            {
                Provider = Control1000000013;
                SubPageLink = No = field("Document No");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Post Payment")
            {
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*
                    TESTFIELD("Pay Mode");
                    IF "Pay Mode" = "Pay Mode"::Cheque THEN
                      TESTFIELD("Cheque No.");
                    IF Posted THEN
                    ERROR('This payment is already posted');
                    */
                    if Rec.Status <> Rec.Status::Approved then
                        Error('Document must be approved');

                    UserSetup.Get(Rec."User ID");

                    if Rec."Transaction Date" <> Today then begin
                        Rec."Transaction Date" := Today;
                        Rec.Modify;
                    end;
                    /*
                    TillNo:='';
                    TellerTill.RESET;
                    TellerTill.SETRANGE(TellerTill."Account Type",TellerTill."Account Type"::Cashier);
                    TellerTill.SETRANGE(TellerTill."Cashier ID",USERID);
                    IF TellerTill.FIND('-') THEN BEGIN
                    TillNo:=TellerTill."No.";
                    TellerTill.CALCFIELDS(TellerTill.Balance);
                    
                    CurrentTellerAmount:=TellerTill.Balance;
                    
                    IF CurrentTellerAmount-Amount<=TellerTill."Min. Balance" THEN
                    MESSAGE('You need to add more money from the treasury since your balance has gone below the teller replenishing level.');
                    
                    IF (CurrentTellerAmount - Amount) < 0 THEN
                    ERROR('You do not have enough money to carry out this transaction.');
                    
                    IF CurrentTellerAmount - Amount>=TellerTill."Maximum Teller Withholding" THEN
                    MESSAGE('You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.');
                    
                    END ELSE BEGIN
                    IF CurrentTellerAmount + Amount>=TellerTill."Maximum Teller Withholding" THEN
                    MESSAGE('You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.');
                    END;
                    
                    
                    
                    IF TillNo = '' THEN
                    ERROR('Teller account not set-up.');
                    */
                    //Check Teller Balances

                    CashOfficeUserTemplate.Get(Rec."User ID");
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", CashOfficeUserTemplate."Payment Journal Template");
                    GenJournalLine.SetRange("Journal Batch Name", CashOfficeUserTemplate."Payment Journal Batch");
                    GenJournalLine.DeleteAll;

                    /*
                    
                    GenJournalLine.INIT;
                    GenJournalLine."Journal Template Name":=CashOfficeUserTemplate."Payment Journal template";
                    GenJournalLine."Journal Batch Name":=CashOfficeUserTemplate."Payment Journal batch";
                    GenJournalLine."Line No.":=GenJournalLine."Line No."+1000;
                    GenJournalLine."Document No.":="Transaction No.";
                    GenJournalLine."Posting Date":="Transaction Date";
                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::"Bank Account";
                    GenJournalLine."Account No.":=TillNo;
                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    GenJournalLine.Description:='BOSA Imprest payment';
                    GenJournalLine.Amount:=-Amount;
                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                    GenJournalLine."Shortcut Dimension 2 Code":=dbranch;
                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    IF GenJournalLine.Amount<>0 THEN
                    GenJournalLine.INSERT;
                    */

                    //
                    //add members to batch
                    BatchMembers();
                    //The break down
                    BOSAPAY.Reset;
                    BOSAPAY.SetRange(BOSAPAY."Document No", Rec."Transaction No.");
                    if BOSAPAY.Find('-') then begin
                        repeat

                            if UserSetup."Global Dimension 1 Code" <> '' then
                                if BOSAPAY."Shortcut Dimension 1 Code" <> UserSetup."Global Dimension 1 Code" then
                                    Error('User %1 can only process from Center %2', Rec."User ID", UserSetup."Global Dimension 1 Code");
                            if UserSetup."Global Dimension 2 Code" <> '' then
                                if BOSAPAY."Shortcut Dimension 2 Code" <> UserSetup."Global Dimension 2 Code" then
                                    Error('User %1 can only process from Center %2', Rec."User ID", UserSetup."Global Dimension 2 Code");
                            /*
                            ReceiptsandPaymentTypes.GET(BOSAPAY."Payment Types",ReceiptsandPaymentTypes.Type::Payment);
                            IF NOT TariffCodes.GET(ReceiptsandPaymentTypes."Withholding Tax Code") THEN ERROR('Please specify W/Tax code for %1',BOSAPAY."Payment Types");
                            Payee:=0;
                            Payee:=ROUND((BOSAPAY.Amount)* TariffCodes.Percentage/100);//3/10);

                            //MESSAGE('cHECKING');
                            GenJournalLine.INIT;
                            GenJournalLine."Journal Template Name":=CashOfficeUserTemplate."Payment Journal Template";
                            GenJournalLine."Journal Batch Name":=CashOfficeUserTemplate."Payment Journal Batch";
                            GenJournalLine."Line No.":=GenJournalLine."Line No."+1000;
                            GenJournalLine."Document No.":="Transaction No.";
                            GenJournalLine."Posting Date":="Transaction Date";
                            GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                            GenJournalLine."Account No.":=BOSAPAY."Savings Account";
                            GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine.Description:=BOSAPAY.Description;
                            GenJournalLine."External Document No.":=BOSAPAY."External DOC No";
                            GenJournalLine.Amount:=(BOSAPAY.Amount-Payee)*-1;
                            //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=BOSAPAY."G/L Account No.";
                            //GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code":=BOSAPAY."Shortcut Dimension 1 Code";
                            GenJournalLine."Shortcut Dimension 2 Code":=BOSAPAY."Shortcut Dimension 2 Code";
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                            IF GenJournalLine.Amount<>0 THEN
                            GenJournalLine.INSERT;
                            */

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := CashOfficeUserTemplate."Payment Journal Template";
                            GenJournalLine."Journal Batch Name" := CashOfficeUserTemplate."Payment Journal Batch";
                            GenJournalLine."Line No." := GenJournalLine."Line No." + 1000;
                            GenJournalLine."Document No." := Rec."Transaction No.";
                            GenJournalLine."Posting Date" := Rec."Transaction Date";
                            GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                            GenJournalLine."Account No." := BOSAPAY."G/L Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine.Description := CopyStr(BOSAPAY."Member Name" + ' ' + BOSAPAY.Description, 1, 50);
                            GenJournalLine."External Document No." := BOSAPAY."External DOC No";
                            GenJournalLine.Amount := BOSAPAY.Amount;
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=BOSAPAY."G/L Account No.";
                            //GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := BOSAPAY."Shortcut Dimension 1 Code";
                            GenJournalLine."Shortcut Dimension 2 Code" := BOSAPAY."Shortcut Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;



                            //Withholding Tax

                            //MESSAGE('cHECKING');
                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := CashOfficeUserTemplate."Payment Journal Template";
                            GenJournalLine."Journal Batch Name" := CashOfficeUserTemplate."Payment Journal Batch";
                            GenJournalLine."Line No." := GenJournalLine."Line No." + 1000;
                            GenJournalLine."Document No." := Rec."Transaction No.";
                            GenJournalLine."Posting Date" := Rec."Transaction Date";
                            //ReceiptsandPaymentTypes.GET(BOSAPAY."Payment Types",ReceiptsandPaymentTypes.Type::Payment);
                            //IF NOT TariffCodes.GET(ReceiptsandPaymentTypes."Withholding Tax Code") THEN ERROR('Please specify W/Tax code for %1',BOSAPAY."Payment Types");
                            GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                            GenJournalLine."Account No." := TariffCodes."Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine.Description := CopyStr('Withholding Tax' + ' ' + BOSAPAY.Description, 1, 50);
                            GenJournalLine."External Document No." := BOSAPAY."External DOC No";
                            GenJournalLine.Amount := BOSAPAY."W/Tax Amount" * -1;//Payee*-1;
                                                                                 //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                                                 //GenJournalLine."Bal. Account No.":=BOSAPAY."G/L Account No.";
                                                                                 //GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := BOSAPAY."Shortcut Dimension 1 Code";
                            GenJournalLine."Shortcut Dimension 2 Code" := BOSAPAY."Shortcut Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;


                        //Withholding Tax

                        until BOSAPAY.Next = 0;
                    end;

                    //Post New
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", CashOfficeUserTemplate."Payment Journal Template");
                    GenJournalLine.SetRange("Journal Batch Name", CashOfficeUserTemplate."Payment Journal Batch");
                    if GenJournalLine.Find('-') then begin
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);
                    end;

                    Post := false;
                    Post := JournlPosted.PostedSuccessfully();
                    if Post then begin
                        //Post New
                        Rec."Posted By" := UserId;
                        Rec.Posted := true;
                        Rec.Modify;

                        Message('Transactions Succesfully Posted');
                    end

                end;
            }
            action("Print/Preview")
            {
                ApplicationArea = All;
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin

                    Rec.Reset;
                    Rec.SetFilter(Rec."Transaction No.", Rec."Transaction No.");
                    Report.Run(39004370, true, true, Rec);
                    Rec.Reset;
                end;
            }
            action(Import_Payment_Line)
            {
                ApplicationArea = All;
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    BosaPaymentH.Reset;
                    BosaPaymentH.SetRange(BosaPaymentH."Transaction No.", Rec."Transaction No.");
                    if BosaPaymentH.Find('-') then begin
                        BOSAPAY.Reset;
                        BOSAPAY.SetRange(BOSAPAY."Document No", BosaPaymentH."Transaction No.");
                        Xmlport.Run(39004247);
                    end;
                end;
            }
            action("Send Board/Staff SMS")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    BOSAPAY.Reset;
                    BOSAPAY.SetRange(BOSAPAY."Document No", Rec."Transaction No.");
                    if BOSAPAY.Find('-') then begin
                        Report.Run(39004334, true, false, BOSAPAY);
                    end;
                end;
            }
            separator(Action14)
            {
            }
            action("Check Budgetary Availability")
            {
                ApplicationArea = All;
                Caption = 'Check Budgetary Availability';
                Image = Balance;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    BCSetup: Record "Budgetary Control Setup";
                begin
                    if not (Rec.Status = Rec.Status::Pending) then begin
                        Error('Document must be Pending/Open');
                    end;

                    BCSetup.Get;
                    if not BCSetup.Mandatory then
                        exit;

                    if not AllFieldsEntered then
                        Error('Some of the Key Fields on the Lines:[ACCOUNT NO.,AMOUNT] Have not been Entered please RECHECK your entries');
                    //First Check whether other lines are already committed.
                    Commitments.Reset;
                    Commitments.SetRange(Commitments."Document Type", Commitments."document type"::"Payment Voucher");
                    Commitments.SetRange(Commitments."Document No.", Rec."Transaction No.");
                    if Commitments.Find('-') then begin
                        if Confirm('Lines in this Document appear to be committed do you want to re-commit?', false) = false then begin exit end;
                        Commitments.Reset;
                        Commitments.SetRange(Commitments."Document Type", Commitments."document type"::"Payment Voucher");
                        Commitments.SetRange(Commitments."Document No.", Rec."Transaction No.");
                        Commitments.DeleteAll;
                    end;

                    CheckBudgetAvail.CheckPVBoard(Rec);
                end;
            }
            action("Cancel Budget Commitment")
            {
                ApplicationArea = All;
                Caption = 'Cancel Budget Commitment';
                Image = CancelAllLines;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not (Rec.Status = Rec.Status::Pending) then begin
                        Error('Document must be Pending/Open');
                    end;

                    if Confirm('Do you Wish to Cancel the Commitment entries for this document', false) = false then begin exit end;

                    Commitments.Reset;
                    Commitments.SetRange(Commitments."Document Type", Commitments."document type"::"Payment Voucher");
                    Commitments.SetRange(Commitments."Document No.", Rec."Transaction No.");
                    Commitments.DeleteAll;

                    PayLine.Reset;
                    PayLine.SetRange(PayLine."Document No", Rec."Transaction No.");
                    if PayLine.Find('-') then begin
                        repeat
                            PayLine.Committed := false;
                            PayLine.Modify;
                        until PayLine.Next = 0;
                    end;
                end;
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Send A&pproval Request';
                    Enabled = not OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovals: Codeunit "Custom Approvals Codeunit";
                    begin
                        if not LinesExists then
                            Error('There are no Lines created for this Document');

                        if not AllFieldsEntered then
                            Error('Some of the Key Fields on the Lines:[ACCOUNT NO.,AMOUNT] Have not been Entered please RECHECK your entries');

                        //Ensure No Items That should be committed that are not
                        if LinesCommitmentStatus then
                            Error('There are some lines that have not been committed');

                        VarVariant := Rec;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                            CustomApprovals.OnSendDocForApproval(VarVariant);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovals: Codeunit "Custom Approvals Codeunit";
                    begin
                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
            }
            group(Navigate)
            {
                Caption = 'Navigate';
                action(Approvals)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /*
                        DocumentType := DocumentType::"Payment Voucher";
                        ApprovalEntries.Setfilters(DATABASE::"Payments Header","Document Type","No.");
                        ApprovalEntries.RUN;
                        */
                        ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId)

                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = All;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId)
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = All;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId)
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId)
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Approval Comments";
                    RunPageLink = "Table ID" = const(39005498),
                                  "Document No." = field("No. Series");
                    Visible = OpenApprovalEntriesExistForCurrUser;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Payment Type" := Rec."payment type"::Staff;
    end;

    trigger OnOpenPage()
    begin
        if Rec.Posted = true then begin
            CurrPage.Editable := false;
        end;
    end;

    var
        Approval: Record "Signatory Application";
        ApprovalUsers: Record "Next of KIN";
        DActivity: Code[10];
        dbranch: Code[10];
        UsersID: Record User;
        TillNo: Code[20];
        TellerTill: Record "Bank Account";
        CurrentTellerAmount: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        BOSAPAY: Record "Payment Line Board";
        BosaPaymentH: Record "Payments Header Board";
        Payee: Decimal;
        TariffCodes: Record "Tariff Code s";
        ReceiptsandPaymentTypes: Record "Receipts and Payment Types";
        UserSetup: Record "User Setup";
        CashOfficeUserTemplate: Record "Cash Office User Template";
        "NOT OpenApprovalEntriesExist": Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        [InDataSet]
        StatusEditableApproved: Boolean;
        HasLines: Boolean;
        AllKeyFieldsEntered: Boolean;
        Commitments: Record Committment;
        CheckBudgetAvail: Codeunit "Budgetary Control";
        PayLine: Record "Payment Line Board";
        Post: Boolean;
        JournlPosted: Codeunit po;


    procedure LinesExists(): Boolean
    var
        PayLines: Record "Payment Line Board";
    begin
        HasLines := false;
        PayLines.Reset;
        PayLines.SetRange(PayLines."Document No", Rec."Transaction No.");
        if PayLines.Find('-') then begin
            HasLines := true;
            exit(HasLines);
        end;
    end;


    procedure AllFieldsEntered(): Boolean
    var
        PayLines: Record "Payment Line Board";
    begin
        AllKeyFieldsEntered := true;
        PayLines.Reset;
        PayLines.SetRange(PayLines."Document No", Rec."Transaction No.");
        if PayLines.Find('-') then begin
            repeat
                if (PayLines."G/L Account No." = '') or (PayLines.Amount <= 0) then
                    AllKeyFieldsEntered := false;
            until PayLines.Next = 0;
            exit(AllKeyFieldsEntered);
        end;
    end;


    procedure LinesCommitmentStatus() Exists: Boolean
    var
        BCSetup: Record "Budgetary Control Setup";
    begin
        if BCSetup.Get() then begin
            if not BCSetup.Mandatory then begin
                Exists := false;
                exit;
            end;
        end else begin
            Exists := false;
            exit;
        end;
        Exists := false;
        PayLine.Reset;
        PayLine.SetRange(PayLine."Document No", Rec."Transaction No.");
        PayLine.SetRange(PayLine.Committed, false);
        PayLine.SetRange(PayLine."Budgetary Control A/C", true);
        if PayLine.Find('-') then
            Exists := true;
    end;

    local procedure BatchMembers()
    var
        PaymentLineBoard: Record "Payment Line Board";
        PaymentLineTemp: Record "Payment Line Temp";
        i: Integer;
    begin
        PaymentLineTemp.DeleteAll;
        PaymentLineBoard.Reset;
        PaymentLineBoard.SetRange(PaymentLineBoard."Document No", Rec."Transaction No.");
        PaymentLineBoard.FindSet;
        repeat
            PaymentLineTemp.Init;
            PaymentLineTemp."Document No" := PaymentLineBoard."Document No";
            PaymentLineTemp."Member No" := PaymentLineBoard."Member No.";
            if not PaymentLineTemp.Insert then i += 1;
        until PaymentLineBoard.Next = 0;

        PaymentLineTemp.Reset;
        PaymentLineTemp.SetRange(PaymentLineTemp."Document No", Rec."Transaction No.");
        if PaymentLineTemp.FindSet then
            repeat
                PaymentLineBoard.Reset;
                PaymentLineBoard.SetRange(PaymentLineBoard."Document No", PaymentLineTemp."Document No");
                PaymentLineBoard.SetRange(PaymentLineBoard."Member No.", PaymentLineTemp."Member No");
                if PaymentLineBoard.FindSet then begin
                    PaymentLineBoard.CalcSums("Net Amount");

                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := CashOfficeUserTemplate."Payment Journal Template";
                    GenJournalLine."Journal Batch Name" := CashOfficeUserTemplate."Payment Journal Batch";
                    GenJournalLine."Line No." := GenJournalLine."Line No." + 1000;
                    GenJournalLine."Document No." := Rec."Transaction No.";
                    GenJournalLine."Posting Date" := Rec."Transaction Date";
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := PaymentLineBoard."Savings Account";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := Rec.Remarks;
                    GenJournalLine."External Document No." := BOSAPAY."External DOC No";
                    GenJournalLine.Amount := (PaymentLineBoard."Net Amount" * -1);
                    //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                    //GenJournalLine."Bal. Account No.":=BOSAPAY."G/L Account No.";
                    //GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    GenJournalLine."Shortcut Dimension 1 Code" := PaymentLineBoard."Shortcut Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := PaymentLineBoard."Shortcut Dimension 2 Code";
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                end;
            until PaymentLineTemp.Next = 0;





        /*
        ReceiptsandPaymentTypes.GET(BOSAPAY."Payment Types",ReceiptsandPaymentTypes.Type::Payment);
        IF NOT TariffCodes.GET(ReceiptsandPaymentTypes."Withholding Tax Code") THEN ERROR('Please specify W/Tax code for %1',BOSAPAY."Payment Types");
        Payee:=0;
        Payee:=ROUND((BOSAPAY.Amount)* TariffCodes.Percentage/100);//3/10);
        */

    end;
}

