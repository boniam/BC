#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532299 "Cashier Transactions"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "Cashier Transactions";
    SourceTableView = sorting(No)
                      order(descending);

    layout
    {
        area(content)
        {
            group(Transactions)
            {
                Caption = 'Transactions';
                field(No; REC.No)
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                    Editable = AccNo;
                }
                field("Bank Status"; Rec."Bank Status")
                {
                    ApplicationArea = All;
                }
                field(mNO; REC."Member No.")
                {
                    ApplicationArea = All;
                    Caption = 'Member No.';
                    Editable = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Editable = TransType;

                    trigger OnValidate()
                    begin
                        FChequeVisible := false;
                        BChequeVisible := false;
                        BReceiptVisible := false;
                        BOSAReceiptChequeVisible := false;
                        AllAmount := false;
                        DiscCH := false;
                        FLien := false;

                        if REC.Type = REC.Type::"Cheque Deposit" then begin
                            FChequeVisible := true;
                            DiscCH := true;
                        end;

                        if REC.Type = REC.Type::"Bankers Cheque" then
                            BChequeVisible := true;

                        if REC.Type = REC.Type::"Credit Receipt" then begin
                            BReceiptVisible := true;
                            AllAmount := true;
                        end;

                        if REC.Type = REC.Type::"Credit Cheque" then begin
                            FChequeVisible := true;
                            BOSAReceiptChequeVisible := true;
                            AllAmount := true;
                        end;

                        if REC.Type = REC.Type::Lien then begin
                            FLien := true;
                        end;
                    end;
                }
                field(Amount; REC.Amount)
                {
                    ApplicationArea = All;
                    Editable = Amont;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Editable = Currr;
                    Visible = false;
                }
                field(Type; REC.Type)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                group(BCheque)
                {
                    Caption = '.';
                    Visible = BChequeVisible;
                    field(Payee; REC.Payee)
                    {
                        ApplicationArea = All;
                    }
                    field("Post Dated"; Rec."Post Dated")
                    {
                        ApplicationArea = All;
                    }
                    field("Bankers Cheque No"; Rec."Bankers Cheque No")
                    {
                        ApplicationArea = All;
                        Caption = 'Bankers Cheque No';
                    }
                    field("Bankers Cheque Clearing Acc."; Rec."Bank Account")
                    {
                        ApplicationArea = All;
                        Caption = 'Bankers Cheque Clearing Acc.';
                        Visible = true;
                    }
                }
                group(BReceipt)
                {
                    Caption = '.';
                    Visible = BReceiptVisible;
                    field("Member No."; REC."Member No.")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    //TODO field("Allocated Amount"; Rec."Allocated Amount")
                    // {
                    //     ApplicationArea = All;
                    // }
                }
                group("Lien Transaction")
                {
                    Caption = '.';
                    Visible = FLien;
                    field("Expiry Date"; Rec."Expected Maturity Date")
                    {
                        ApplicationArea = All;
                        Editable = true;
                    }
                }
                group(FCheque)
                {
                    Caption = '.';
                    Visible = FChequeVisible;
                    field("Cheque Type"; Rec."Cheque Type")
                    {
                        ApplicationArea = All;
                    }
                    field(BchequeNo; REC."Cheque No")
                    {
                        ApplicationArea = All;
                        Caption = ' Cheque No';
                    }
                    field("Bank Account"; Rec."Bank Account")
                    {
                        ApplicationArea = All;
                        Caption = 'Bank';
                        Visible = true;
                    }
                    field("Cheque Issueing Bank"; Rec."Cheque Issueing Bank")
                    {
                        ApplicationArea = All;
                    }
                    field("Cheque Date"; Rec."Cheque Date")
                    {
                        ApplicationArea = All;
                    }
                    field("Cheque Status"; Rec."Cheque Status")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Expected Maturity Date"; Rec."Expected Maturity Date")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    group(BOSAReceiptCheque)
                    {
                        Caption = '.';
                        Visible = BOSAReceiptChequeVisible;
                    }
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Book Balance"; Rec."Book Balance")
                {
                    ApplicationArea = All;
                }
                field("Available Balance"; Rec."Available Balance")
                {
                    ApplicationArea = All;
                    Caption = 'Available Balance';
                    Editable = false;
                }
                field("New Account Balance"; Rec."New Account Balance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Deposited By"; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = Remarrrks;
                }
                field("ID No"; Rec."ID No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Finger Print Registered"; Rec."Finger Print Registered")
                {
                    ApplicationArea = All;
                }
                field(Cashier; REC.Cashier)
                {
                    ApplicationArea = All;
                }
                field("Till Name"; Rec."Till Name")
                {
                    ApplicationArea = All;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                    ApplicationArea = All;
                }
                field(Status; REC.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Signing Instructions"; Rec."Signing Instructions")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Posted; REC.Posted)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Attempted Self Transaction"; Rec."Attempted Self Transaction")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control37; "Member Picture & Signature")
            {
                Caption = 'Approved Images';
                SubPageLink = "Member No" = field("Member No.");
            }
            systempart(Control13; Links)
            {
                Visible = false;
            }
            systempart(Control12; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Transaction)
            {
                Caption = 'Transaction';
                action(Statement)
                {
                    ApplicationArea = All;
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        Account.Reset;
                        Account.SetRange(Account."No.", REC."Account No");
                        if Account.Find('-') then
                            Report.Run(39004257, true, false, Account)
                    end;
                }
                action("Account Page")
                {
                    ApplicationArea = All;
                    Caption = 'Account Page';
                    Image = Vendor;
                    Promoted = true;
                    RunObject = Page "Savings Account Card";
                    RunPageLink = "No." = field("Account No");
                }
                separator(Action15)
                {
                }
                action("Picture & Signature")
                {
                    ApplicationArea = All;
                    Image = Picture;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        ImageData.Reset;
                        ImageData.SetRange(ImageData."Member No", REC."Member No.");
                        if ImageData.Find('-') then begin
                            Page.Run(39004264, ImageData);
                        end;
                    end;
                }
                separator(Action9)
                {
                }
                //TODO action("Stop Cheque")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Stop Cheque';
                //     Image = Stop;
                //     Promoted = true;
                //     PromotedCategory = Process;
                // }
                action("Allocated Amount")
                {
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Cashier Transaction Lines";
                    RunPageLink = "Transaction No" = field(No);
                    Visible = AllAmount;
                }
                action(Signatories)
                {
                    ApplicationArea = All;
                    Image = Signature;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Signatories List";
                    RunPageLink = "Account No" = field("Member No.");
                }
            }
        }
        area(processing)
        {
            action("Post & Print")
            {
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                    Text000: label 'Please complete the biometric verification in the popup window.\.\.\.\You have 15 seconds...\#1';
                    MyDialog: Dialog;
                    MyNext: Integer;
                    SYSGUID: Guid;
                    INT: Integer;
                    ProceedPost: Boolean;
                begin
                    ProceedPost := false;
                    if (REC.Type = REC.Type::"Cash Deposit") or (REC.Type = REC.Type::"Cheque Deposit") then
                        REC.TestField(Remarks);

                    Temp.Get(UserId);

                    if Temp."Member No." = REC."Member No." then begin
                        REC."Attempted Self Transaction" := true;
                        REC.Modify;
                        Message(Text0010);
                        exit;
                    end;

                    if REC.Status = REC.Status::"Pending Approval" then
                        Error('The transaction must be fully approved before proceeding');

                    if REC.Status <> REC.Status::Approved then begin
                        if Rec.Type = Rec.Type::"Cash Withdrawal" then begin

                            Members.Get(REC."Member No.");
                            SYSGUID := CreateGuid;
                            REC.SystemGeneratedGuid := SYSGUID;
                            Clear(Response);
                            REC.Modify;

                            REC."FingerPrint Verified" := false;
                            REC."FingerPrint Verified" := (FingerprintProcessingFn.VerifyFingerPrintsIII(Members."No.", Members.Name, Members."ID No.", SYSGUID));

                            MyNext := 16;
                            MyDialog.Open(Text000, MyNext);
                            repeat
                                Sleep(1000);
                                MyNext := MyNext - 1;
                                MyDialog.Update();
                            until MyNext = 1;
                            MyDialog.Close();

                            REC."FingerPrint Verified" := true;

                            REC.Modify;

                            Response := FingerprintProcessingFn.GenerateToken(SYSGUID);

                            INT := 1;
                            if not (Response = Format(INT)) then begin

                                // Does not match*
                                INT := 2;
                                if Response = Format(INT) then begin
                                    Error('Please Make Sure Fingerprint Matches!!!');
                                    exit
                                end;

                                // No feedback*
                                INT := 0;
                                if Response = Format(INT) then begin
                                    Error('No reponse from fingerprint API!');
                                    exit
                                end;

                                // No feedback**
                                if Response = '' then begin
                                    Error('No reponse from fingerprint API!');
                                    exit
                                end;

                            end;

                        end;
                    end;

                    //MESSAGE('response %1 gui%2' ,Response,SystemGeneratedGuid);

                    // Only cash withdrawal goes through fingerprint
                    if (Response = '1') and (Rec.Type = Rec.Type::"Cash Withdrawal") and (Rec.Status <> Rec.Status::Approved) then
                        ProceedPost := true;

                    // Those that go through board approval
                    if (Rec.Type = Rec.Type::"Cash Withdrawal") and (Rec.Status = Rec.Status::Approved) then
                        ProceedPost := true;

                    // Deposits etc.....
                    if (Rec.Type <> Rec.Type::"Cash Withdrawal") then
                        ProceedPost := true;

                    // Post........
                    if ProceedPost then
                        SaccoT.InitPost(Rec);


                    Commit;

                    Trans.Reset;
                    Trans.SetRange(Trans.No, REC.No);
                    if Trans.Find('-') then begin
                        if REC.Type = REC.Type::"Cash Withdrawal" then
                            Report.Run(39004329, false, true, Trans)
                        else if REC.Type = REC.Type::"Cash Deposit" then
                            Report.Run(39004330, false, true, Trans)
                        else if (REC.Type = REC.Type::"Credit Receipt") or (REC.Type = REC.Type::Other) then
                            Report.Run(39004335, false, true, Trans)
                        else if REC.Type = REC.Type::"Cheque Deposit" then
                            Report.Run(39004331, false, true, Trans)
                        else if REC.Type = REC.Type::"Credit Cheque" then
                            Report.Run(39004335, false, true, Trans)
                        else if REC.Type = REC.Type::"Bankers Cheque" then
                            Report.Run(39004329, false, true, Trans)
                    end;
                    if Rec.Type <> Rec.Type::"Cash Withdrawal" then
                        CurrPage.Close;
                end;
            }
            action("Reset Transaction Date")
            {
                ApplicationArea = All;
                Image = ChangeStatus;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = false;

                trigger OnAction()
                begin

                    Trans.Reset;
                    Trans.SetRange(Trans.Posted, false);
                    Trans.SetRange(Trans.No, REC.No);
                    if Trans.Find('-') then begin

                        REC."Transaction Date" := Today;
                        REC."Transaction Time" := Time;
                        REC.Modify;

                        Message('Transaction date updated');

                    end else
                        Error('Transaction already posted');
                end;
            }
            action("Reprint Slip")
            {
                ApplicationArea = All;
                Caption = 'Reprint Slip';
                Image = DepositSlip;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    REC.TestField(Posted);
                    Trans.Reset;
                    Trans.SetRange(Trans.No, REC.No);
                    if Trans.Find('-') then begin
                        Trans.Dublicate := true;
                        Trans.Modify;
                        Commit;
                    end;

                    Trans.Reset;
                    Trans.SetRange(Trans.No, REC.No);
                    if Trans.Find('-') then begin
                        if (REC.Type = REC.Type::"Cash Withdrawal") then
                            Report.Run(39004329, true, true, Trans)
                        else if REC.Type = REC.Type::"Cash Deposit" then
                            Report.Run(39004330, true, true, Trans)
                        else if (REC.Type = REC.Type::"Credit Receipt") or (REC.Type = REC.Type::Other) then
                            Report.Run(39004335, true, true, Trans)
                        else if REC.Type = REC.Type::"Cheque Deposit" then
                            Report.Run(39004331, true, true, Trans)
                        else if REC.Type = REC.Type::"Credit Cheque" then
                            Report.Run(39004335, true, true, Trans)
                        else if REC.Type = REC.Type::"Bankers Cheque" then
                            Report.Run(39004329, true, true, Trans)
                    end;
                end;
            }
            action("Post Approved Transactions")
            {
                ApplicationArea = All;
                Caption = 'Send Biometrics Approval';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                    Response: Text;
                    CountInt: Integer;
                begin
                    if (REC.Type = REC.Type::"Cash Deposit") or (REC.Type = REC.Type::"Cheque Deposit") then
                        REC.TestField(Remarks);

                    REC.TestField(Remarks);
                    Temp.Get(UserId);

                    if Temp."Member No." = REC."Member No." then begin

                        REC."Attempted Self Transaction" := true;

                        REC.Modify;

                        Message(Text0010);

                        exit;
                    end;
                    if Rec.Type = Rec.Type::"Cash Withdrawal" then begin


                        Account.Get(Rec."Account No");
                        Product.Get(Account."Product Type");

                        Account.CalcFields(Balance, "Balance (LCY)", "ATM Transactions", "Authorised Over Draft", "Lien Placed");

                        AvailableBalance := (Account."Balance (LCY)" + Account."Authorised Over Draft") - (Account."Uncleared Cheques" + Account."ATM Transactions" + Product."Minimum Balance" + Account."Lien Placed");
                        if AvailableBalance < REC.Amount then Error('Amount must be less or equal to %1', AvailableBalance);
                    end;

                    if REC.Status = REC.Status::"Pending Approval" then
                        Error('The transaction must be fully approved before proceeding');

                    if Rec.Type = Rec.Type::"Cash Withdrawal" then
                        if REC.Status <> REC.Status::Approved then begin

                            VarVariant := Rec;
                            if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                                CustomApprovals.OnSendDocForApproval(VarVariant);
                            exit;

                        end;
                    SaccoT.InitPost(Rec);
                end;
            }
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                    Response: Text;
                    CountInt: Integer;
                begin
                    if (REC.Type = REC.Type::"Cash Deposit") or (REC.Type = REC.Type::"Cheque Deposit") then
                        REC.TestField(Remarks);
                    //NOW
                    REC.TestField(Remarks);
                    Temp.Get(UserId);

                    if Temp."Member No." = REC."Member No." then begin

                        REC."Attempted Self Transaction" := true;

                        REC.Modify;

                        Message(Text0010);

                        exit;
                    end;
                    if (REC.Status <> REC.Status::Approved) or (REC.Amount >= 300000) then begin
                        if Rec.Type = Rec.Type::"Cash Withdrawal" then begin

                            Members.Get(REC."Member No.");
                            REC.SystemGeneratedGuid := CreateGuid;
                            REC.Modify;

                            REC."FingerPrint Verified" := false;
                            REC."FingerPrint Verified" := (FingerprintProcessingFn.VerifyFingerPrintsIII(Members."No.", Members.Name, Members."ID No.", REC.SystemGeneratedGuid));
                            REC."FingerPrint Verified" := true;
                            REC.Modify;
                            //verifyfi.RESET;
                            //verifyfi.SETRANGE(verifyfi.Guid,SystemGeneratedGuid);
                            //IF verifyfi.FIND('-') THEN IF verifyfi."Authentication Status"=0 THEN ERROR('Fingerprint did not match') ;
                            //CalcAvailableBal;
                            Account.Get(Rec."Account No");
                            Product.Get(Account."Product Type");

                            Account.CalcFields(Balance, "Balance (LCY)", "ATM Transactions", "Authorised Over Draft", "Lien Placed");

                            AvailableBalance := (Account."Balance (LCY)" + Account."Authorised Over Draft") - (Account."Uncleared Cheques" + Account."ATM Transactions" + Product."Minimum Balance" + Account."Lien Placed");
                            if AvailableBalance < REC.Amount then Error('Amount must be less or equal to %1', AvailableBalance);
                        end;
                        //IF CONFIRM('If done with verification click to proceede') THEN
                        if REC.Status = REC.Status::"Pending Approval" then
                            Error('The transaction must be fully approved before proceeding');

                        if Rec.Type = Rec.Type::"Cash Withdrawal" then
                            /* verifyfi.RESET;
                           verifyfi.SETRANGE(verifyfi.Guid,SystemGeneratedGuid);
                           IF verifyfi.FIND('-') THEN*/
                            //verifyfi.DELETEALL;
                            // MESSAGE('gui%1 match%2',SystemGeneratedGuid,FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid));
                            //MESSAGE('Done Scanning');

                            //MESSAGE('gui%1 match%2',SystemGeneratedGuid,FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid));
                            //IF FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid)<>FORMAT(1) THEN ERROR('fingure prints must match to proceede');
                            //IF  verifyfi."Authentication Status"=1 THEN ERROR('Make sure your fingures match to proceede');
                            // IF CONFIRM('Have fingerprints matched?') THEN BEGIN


                            // WHILE FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid)=FORMAT(0) DO BEGIN
                            //FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid)
                            // END;

                            //  MESSAGE('Is match%1',FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid));
                            //  IF FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid)=FORMAT(0) THEN BEGIN ERROR('Please make sure fingerprint matches'); EXIT END;

                            //MESSAGE('Waiting For Response');
                            if FingerprintProcessingFn.GenerateToken(REC.SystemGeneratedGuid) = Format(2) then begin
                                Response := FingerprintProcessingFn.GenerateToken(REC.SystemGeneratedGuid);
                                //CountInt:=0;
                                contrepeat := 0;
                                //WHILE Response = FORMAT(2) DO BEGIN

                                if Response = Format(2) then begin
                                    //SLEEP(3000);
                                    repeat
                                        contrepeat += 1;
                                        Response := FingerprintProcessingFn.GenerateToken(REC.SystemGeneratedGuid);
                                        //Response<>FORMAT(2);
                                        Sleep(1000);
                                        if contrepeat > 20 then exit;
                                    until Response <> Format(2);

                                    //CountInt+=1;
                                end;
                            end;
                        if Response = Format(0) then begin Error('Please make sure fingerprint matches'); exit end;
                        // WHILE Response = FORMAT(0) DO BEGIN
                        // Response:= FingerprintProcessingFn.GenerateToken(SystemGeneratedGuid);
                    end;
                    Message('response %1 gui%2', Response, REC.SystemGeneratedGuid);
                    if Response <> '' then begin
                        SaccoT.InitPost(Rec);
                    end;
                    /*STATUS:=GenerateToken(MyGuid);
                    
                    //try fetching at this point
                    
                    FingerPrintAuthentication.INIT;
                    FingerPrintAuthentication."Member No.":=MemberNumber;
                    //FingerPrintAuthentication."Authentication Status":=FingerPrintAuthen;  // IF STATUS=FORMAT(0) THEN FingerPrintAuthentication."Authentication Status":=0;
                    //FORMAT(FingerPrintAuthentication."Authentication Status"):=STATUS;
                    EVALUATE(FingerPrintAuthentication."Authentication Status",GenerateToken(MyGuid));
                    //FingerPrintAuthentication.VALIDATE("Authentication Status");
                    //ERROR('STSTUS %1',STATUS);
                     //{IF _runModally=TRUE THEN} END ELSE FingerPrintAuthentication."Authentication Status":=1;
                    FingerPrintAuthentication.Guid:=MyGuid;
                    FingerPrintAuthentication.INSERT;
                    */

                    if Rec.Type <> Rec.Type::"Cash Withdrawal" then
                        CurrPage.Close;

                end;
            }
            action("Till Balance")
            {
                ApplicationArea = All;
                Image = Balance;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page "Bank Account Card";
                RunPageLink = "No." = field("Till Code");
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
                        ApprovalsMgmt.ApproveRecordApprovalRequest(REC.RecordId);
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
                        ApprovalsMgmt.RejectRecordApprovalRequest(REC.RecordId);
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
                        ApprovalsMgmt.DelegateRecordApprovalRequest(REC.RecordId);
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
                    Visible = OpenApprovalEntriesExistForCurrUser;
                }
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
                    begin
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
                    begin
                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
                action(Approvals)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        approvalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        approvalsMgmt.OpenApprovalEntriesPage(REC.RecordId);
                    end;
                }
                action("Member Authorizations")
                {
                    ApplicationArea = All;
                    Image = Zones;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Member Authorisation List";
                    RunPageLink = "Account No" = field("Member No."),
                                  "Make Withdrawals" = filter(true);
                }
                action("Discount Cheque")
                {
                    ApplicationArea = All;
                    Image = MakeAgreement;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;
                    RunObject = Page "Cheque Discounting";
                    RunPageLink = No = field(No),
                                  Type = const("Cheque Deposit");
                    Visible = DiscCH;
                }
                action("Stop Cheque")
                {
                    ApplicationArea = All;
                    Image = VoidCheck;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = FChequeVisible;

                    trigger OnAction()
                    var
                        SaccoT: Codeunit "Sacco Transactions";
                    begin

                        SaccoT.StopCheque(Rec);
                    end;
                }
                action("Clear Lien")
                {
                    ApplicationArea = All;
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin


                        if REC.Type <> REC.Type::Lien then
                            Error('Only applicable to Lien');

                        if Confirm('Are you sure you want to process the selected transactions?', false) = true then begin

                            REC."Cheque Status" := REC."cheque status"::Honoured;
                            REC."Date Cleared" := Today;
                            REC."Cleared By" := UserId;
                            REC.Modify;

                            Message('Lien processed successfully');

                        end;
                    end;
                }
            }
            action(FingerPrints)
            {
                ApplicationArea = All;
                Caption = 'FingerPrints';
                Image = Filed;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    Members.Get(REC."Member No.");
                    REC."FingerPrint Verified" := false;
                    REC.Modify;

                    FingerprintProcessingFn.RunInputFingerPrintsII(Members."No.", Members.Name, Members."ID No.");
                end;
            }
            action(VerifyPrints)
            {
                ApplicationArea = All;
                Caption = 'VerifyPrints';
                Image = ValidateEmailLoggingSetup;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    MyGuid: Guid;
                begin
                    Members.Get(REC."Member No.");
                    REC.SystemGeneratedGuid := CreateGuid;
                    REC.Modify;

                    REC."FingerPrint Verified" := false;
                    REC."FingerPrint Verified" := (FingerprintProcessingFn.VerifyFingerPrintsIII(Members."No.", Members.Name, Members."ID No.", REC.SystemGeneratedGuid));
                    REC.Modify;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        FChequeVisible := false;
        BChequeVisible := false;
        BReceiptVisible := false;
        BOSAReceiptChequeVisible := false;
        AllAmount := false;
        DiscCH := false;
        FLien := false;

        if REC.Type = REC.Type::"Cheque Deposit" then begin
            FChequeVisible := true;
            DiscCH := true;
        end;

        if REC.Type = REC.Type::"Bankers Cheque" then
            BChequeVisible := true;

        if REC.Type = REC.Type::"Credit Receipt" then begin
            BReceiptVisible := true;
            AllAmount := true;
        end;

        if REC.Type = REC.Type::"Credit Cheque" then begin
            FChequeVisible := true;
            BOSAReceiptChequeVisible := true;
            AllAmount := true;
        end;

        if REC.Type = REC.Type::Lien then begin
            FLien := true;
        end;

        SetControlAppearance;
        UpdateControl;
    end;

    trigger OnInit()
    begin
        /*Temp.GET(USERID);
        
        Jtemplate:=Temp."Cashier Journal Template";Jbatch:=Temp."Cashier Journal Batch";TillNo:=Temp."Default  Bank";
        MemberNo:=Temp."Member No.";Excess:=Temp."Excess Account";Shortage:=Temp."Shortage Account";
        
        IF Jtemplate='' THEN
          BEGIN
            ERROR(Text0001);
          END;
        IF Jbatch='' THEN
          BEGIN
            ERROR(Text0002);
          END;
        
        IF TillNo='' THEN
          BEGIN
            ERROR(Text0003);
          END;
        
        IF MemberNo='' THEN
          BEGIN
            ERROR(Text0004);
          END;
        
        IF Shortage='' THEN
          BEGIN
            ERROR(Text0005);
          END;
        
        IF Excess='' THEN
          BEGIN
            ERROR(Text0006);
          END;
          */
        UpdateControl;

    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        Temp.Get(UserId);
        //check for pending documents
        Trans.Reset;
        Trans.SetRange(Trans.Cashier, UserId);
        Trans.SetRange(Trans.Posted, false);
        if Trans.Count > Temp."No of Open Transactions" then begin
            //Purpose of testing    ERROR('There are still some pending document(s) on your account. Please list & select the pending document to use.  ');
        end;

    end;

    trigger OnOpenPage()
    begin

        if REC.Posted = true then
            CurrPage.Editable := false;
    end;

    var
        [InDataSet]
        FChequeVisible: Boolean;
        [InDataSet]
        BChequeVisible: Boolean;
        [InDataSet]
        BReceiptVisible: Boolean;
        [InDataSet]
        BOSAReceiptChequeVisible: Boolean;
        FLien: Boolean;
        Account: Record "Savings Accounts";
        UserSetup: Record "User Setup";
        DBranch: Code[20];
        DActivity: Code[20];
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        Jbatch: Code[20];
        TillNo: Code[20];
        MemberNo: Code[20];
        Text0001: label 'Ensure the Cashier journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in Banking User Setup';
        Text0004: label 'Ensure the Cashier Member no is set up in Banking User Setup';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        AccNo: Boolean;
        TransType: Boolean;
        Amont: Boolean;
        Remarrrks: Boolean;
        AllAmount: Boolean;
        Trans: Record "Cashier Transactions";
        Text0005: label 'Ensure the Cashier Shortage Account is set up in Banking User Setup';
        Text0006: label 'Ensure the Cashier Excess Account iis set up in Banking User Setup';
        Excess: Code[20];
        Shortage: Code[20];
        Currr: Boolean;
        ImageData: Record "Image Data";
        DiscCH: Boolean;
        Text0010: label 'You are not authorised to transact your own account';
        Product: Record "Product Factory";
        AvailableBalance: Decimal;
        FingerprintProcessingFn: Codeunit "Fingerprint Processing Fn";
        Members: Record Members;
        verifyfi: Record "FingerPrint Authentication";
        Response: Text;
        contrepeat: Integer;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(REC.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(REC.RecordId);
    end;


    procedure UpdateControl()
    begin
        if REC.Status = REC.Status::Open then begin
            AccNo := true;
            TransType := true;
            Remarrrks := true;
            Amont := true;
            Currr := true;
        end;

        //TODO
        if REC.Status = REC.Status::"Pending Approval" then begin
            AccNo := false;
            TransType := false;
            Remarrrks := false;
            Amont := false;
            Currr := false;


            if REC.Status = REC.Status::Rejected then begin
                AccNo := false;
                TransType := false;
                Remarrrks := false;
                Amont := false;
                Currr := false;
            end;

            if REC.Status = REC.Status::Approved then begin
                AccNo := false;
                TransType := false;
                Remarrrks := false;
                Amont := false;
                Currr := false;

            end;
            if REC.Type = REC.Type::"Cheque Deposit" then
    ;

        end;
    END;
}

