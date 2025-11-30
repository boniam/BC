#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532649 "Delegates Payment Card"
{
    PageType = Card;
    SourceTable = "Delegates Payment";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Delegate Group"; Rec."Delegate Group")
                {
                    ApplicationArea = All;
                }
                field("Delegate Group Description"; Rec."Delegate Group Description")
                {
                    ApplicationArea = All;
                }
                field("Minute No."; Rec."Minute No.")
                {
                    ApplicationArea = All;
                }
                field("Amount To Pay"; Rec."Amount To Pay")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field("Payment Frequency"; Rec."Payment Frequency")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Payment Made To"; Rec."Payment Made To")
                {
                    ApplicationArea = All;
                }
                field("Payment Description"; Rec."Payment Description")
                {
                    ApplicationArea = All;
                }
                field("Total Payment"; Rec."Total Payment")
                {
                    ApplicationArea = All;
                }
                field("Period Ending Date"; Rec."Period Ending Date")
                {
                    ApplicationArea = All;
                }
            }
            group("Other Details")
            {
                Editable = PageEditable;
                field("Electoral Zone"; Rec."Electoral Zone")
                {
                    ApplicationArea = All;
                }
                field("Electoral Zone Name"; Rec."Electoral Zone Name")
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
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("Sub-County"; Rec."Sub-County")
                {
                    ApplicationArea = All;
                }
                field("County Name"; Rec."County Name")
                {
                    ApplicationArea = All;
                }
                field("Sub-County Name"; Rec."Sub-County Name")
                {
                    ApplicationArea = All;
                }
                field("Approval Date"; Rec."Approval Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field("Date Posted"; Rec."Date Posted")
                {
                    ApplicationArea = All;
                }
            }
            part(Control25; "Delegates Payment Line List")
            {
                Editable = PageEditable;
                SubPageLink = Code = field(Code),
                              "Delegate Group" = field("Delegate Group");
            }
        }
    }

    actions
    {
        area(creation)
        {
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
                        Rec.TestField(Rec."Minute No.");
                        Rec.TestField(Rec."Delegate Group");
                        Rec.TestField(Rec."Amount To Pay");
                        Rec.TestField(Rec."Total Payment");
                        Rec.TestField(Rec."Posting Date");
                        Rec.TestField(Rec."Document No.");
                        Rec.TestField(Rec."Transaction Type");
                        Rec.TestField(Rec."Payment Frequency");

                        if not LinesExists then
                            Error('There are no Lines created for this Document');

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
                action(Reopen)
                {
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Posted, false);
                        if not Confirm('Are you sure you want to reopen this document?') then
                            exit;
                        Rec.Status := Rec.Status::Open;
                        Rec.Modify;
                    end;
                }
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
                action(Post)
                {
                    ApplicationArea = All;
                    Image = PostDocument;
                    Promoted = true;
                    PromotedCategory = Category8;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec.Posted, false);
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                        if not Confirm('Are you sure you want to post this transaction?') then exit;
                        //SaccoTransactions
                        Temp.Get(UserId);
                        AccountNo := '';
                        Jtemplate := Temp."Autorecovery Journal Template";
                        JBatch := Temp."Autorecovery Journal Batch";
                        Tillno := Temp."Default  Bank";
                        CmemberNo := Temp."Member No.";
                        Excess := Temp."Excess Account";
                        Shortage := Temp."Shortage Account";

                        if Jtemplate = '' then begin
                            Error(Text0001);
                        end;

                        if JBatch = '' then begin
                            Error(Text0002);
                        end;
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                        GenJournalLine.SetRange("Journal Batch Name", JBatch);
                        GenJournalLine.DeleteAll;

                        DelegatePaymentLine.Reset;
                        DelegatePaymentLine.SetRange(Code, Rec.Code);
                        DelegatePaymentLine.SetRange(Posted, false);
                        if DelegatePaymentLine.Find('-') then begin
                            repeat
                                //get Fosa Account
                                Members.Get(DelegatePaymentLine."Delegate MNO.");
                                Account.Reset;
                                Account.SetRange("Member No.", Members."No.");
                                Account.SetRange("Loan Disbursement Account", true);
                                Account.SetCurrentkey(Blocked);
                                if Account.Find('-') then begin
                                    AccountNo := Account."No.";
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Document No." := Rec."Document No.";
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := AccountNo;
                                    GenJournalLine."External Document No." := DelegatePaymentLine."Tariff Code";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := Rec."Posting Date";
                                    GenJournalLine.Description := PadStr(Format(Rec."Payment Frequency") + '-' + Rec."Payment Description" + '-' + DelegatesTariff.Description, 50);
                                    GenJournalLine.Amount := DelegatePaymentLine."Amount Payable" * -1;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    DelegatesTariff.Get(DelegatePaymentLine."Tariff Code");
                                    GenJournalLine."Bal. Account No." := DelegatesTariff."Account No.";
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DelegatePaymentLine."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := DelegatePaymentLine."Global Dimension 2 Code";
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;
                                    //Charges
                                    /*
                                    TCharges:=0;
                                    TransactionCharges.RESET;
                                    TransactionCharges.SETRANGE(TransactionCharges."Transaction Type","Transaction Type");
                                    IF TransactionCharges.FIND('-') THEN
                                      BEGIN
                                        REPEAT
                                        IF (TransactionCharges."Transaction Charge Category"=TransactionCharges."Transaction Charge Category"::Normal) OR
                                        (TransactionCharges."Transaction Charge Category"=TransactionCharges."Transaction Charge Category"::"Stamp Duty") THEN
                                        BEGIN
                                            LineNo:=LineNo+10000;
                                            ChargeAmount:=0;
                                            IF TransactionCharges."Charge Type"=TransactionCharges."Charge Type"::"% of Amount" = TRUE THEN
                                            ChargeAmount:=("Amount Requested"*TransactionCharges."Percentage of Amount")*0.01
                                            ELSE ChargeAmount:=TransactionCharges."Charge Amount";
                                            IF TransactionCharges."Charge Type" = TransactionCharges."Charge Type"::Staggered THEN
                                              BEGIN
                                              TransactionCharges.TESTFIELD(TransactionCharges."Staggered Charge Code");
                                              TariffDetails.RESET;
                                              TariffDetails.SETRANGE(TariffDetails.Code,TransactionCharges."Staggered Charge Code");
                                              IF TariffDetails.FIND('-') THEN
                                                  BEGIN
                                                  REPEAT
                                                  IF ("Amount Requested" >= TariffDetails."Lower Limit") AND ("Amount Requested" <= TariffDetails."Upper Limit") THEN
                                                    BEGIN
                                                    IF TariffDetails."Use Percentage"=TRUE THEN
                                                      BEGIN
                                                        ChargeAmount:="Amount Requested"*TariffDetails.Percentage*0.01;
                                                      END ELSE
                                                      BEGIN
                                                        ChargeAmount := TariffDetails."Charge Amount";
                                                      END;
                                                    END;
                                                  UNTIL TariffDetails.NEXT =0;
                                                  END;
                                              END;

                                        END;
                                        UNTIL TransactionCharges.NEXT=0;
                                    END;
                                    */
                                end else
                                    Error('Account Not Found for %1', DelegatePaymentLine."Delegate MNO.");
                                //**************

                                //Post
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                                if GenJournalLine.Find('-') then begin
                                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                                end;
                                //Post
                                DelegatePaymentLine.Posted := true;
                                DelegatePaymentLine."Posting Date" := Today;
                                DelegatePaymentLine.Modify;
                                Commit;
                            until DelegatePaymentLine.Next = 0;
                        end;
                        Rec.Posted := true;
                        Rec."Posted By" := UserId;
                        Rec."Posting Date" := Today;
                        Rec."Date Posted" := Today;
                        Rec.Modify;
                        Message('Posted Successfully');

                    end;
                }
                action("Payment Slip")
                {
                    ApplicationArea = All;
                    Image = Receipt;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        DPay.Reset;
                        DPay.SetRange(Code, Rec.Code);
                        if DPay.Find('-') then
                            Report.Run(52018552, true, true, DPay);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        DPay: Record "Delegates Payment";
        "NOT OpenApprovalEntriesExist": Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        HasLines: Boolean;
        PageEditable: Boolean;
        DelegateMembersRetirementss: Record "Delegate Members Retirementss";
        DelegateMemberss: Record "Delegate Memberss";
        SaccoTransactions: Codeunit "Sacco Transactions";
        Temp: Record "Banking User Template";
        Jtemplate: Code[30];
        JBatch: Code[30];
        UserSetup: Record "User Setup";
        DBranch: Code[20];
        DelegatePaymentLine: Record "Delegate Payment Line";
        DActivity: Code[20];
        Tillno: Code[20];
        CmemberNo: Code[20];
        Excess: Code[20];
        Shortage: Code[20];
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        GenSetup: Record "General Set-Up";
        Acc: Record "Savings Accounts";
        DelegatesTariff: Record "Delegates Tariff";
        BankSetup: Record "Banking User Template";
        BankAccount: Record "Bank Account";
        CurrentTellerAmount: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Account: Record "Savings Accounts";
        AccountTypes: Record "Product Factory";
        ProdType: Record "Product Factory";
        TransType: Record "Transaction Types";
        Employer: Record Customer;
        AccountNo: Code[20];
        Members: Record Members;


    procedure LinesExists(): Boolean
    var
        PayLines: Record "Delegate Members Retirementss";
    begin
        HasLines := false;
        DelegatePaymentLine.Reset;
        DelegatePaymentLine.SetRange(DelegatePaymentLine.Code, Rec.Code);
        if DelegatePaymentLine.Find('-') then begin
            HasLines := true;
            exit(HasLines);
        end;
    end;


    procedure UpdateControls()
    begin
        if (Rec.Status <> Rec.Status::Open) or (Rec.Posted = true) then
            PageEditable := false else
            PageEditable := true;
    end;
}

