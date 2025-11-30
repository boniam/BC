codeunit 51532055 "Approval Man. Custom"
{

    Permissions = TableData "Approval Entry" = Rimd,
                  TableData "Approval Comment Line" = rimd,
                  TableData "Posted Approval Entry" = rimd,
                  TableData "Posted Approval Comment Line" = rimd,
                  TableData "Overdue Approval Entry" = rimd,
                  TableData "Notification Entry" = rimd;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', false, false)]
    local procedure OnSetStatusToPendingApproval(var Variant: Variant; var IsHandled: Boolean);
    var
        RecRef: RecordRef;
        // IsHandled: Boolean;
        CustApp: Codeunit "Custom Approvals Codeunit";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        IncomingDocument: Record "Incoming Document";
    begin
        RecRef.GetTable(Variant);
        IsHandled := true;
        CustApp.SetStatusToPending(RecRef, IsHandled);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnBeforeRejectApprovalRequestsForRecord', '', false, false)]
    local procedure OnBeforeRejectApprovalRequestsForRecord(RecRef: RecordRef; WorkflowStepInstance: Record "Workflow Step Instance"; var IsHandled: Boolean)
    var
        CustApp: Codeunit "Custom Approvals Codeunit";
    begin
        // CustApp.Reject(RecRef);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', false, false)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean);
    var
        CustApp: Codeunit "Custom Approvals Codeunit";
    begin
        Handled := true;
        CustApp.Release(RecRef, Handled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', false, false)]
    local procedure OnOpenDocument(RecRef: RecordRef; var Handled: Boolean);
    var
        CustApp: Codeunit "Custom Approvals Codeunit";
    begin
        Handled := true;
        CustApp.Reopen(RecRef, Handled);
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', false, false)]
    local procedure OnPopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
    var
        Loans: Record Loans;
        MemberApp: Record "Member Application";
        SavingsApp: Record "Savings Account Application";
        SalaryHeader: Record "Salary Header";
        CheckoffHeader: Record "Checkoff Header";
        AccountTransfer: Record "Account Transfer Header";
        MemberChange: Record "Reactivate/Deactivate Header";
        LoanDisb: Record "Loan Disbursement Header";
        LoanInterest: Record "Interest Header";
        Memwith: Record "Member withdrawal Notice";
        MemClosure: Record "Membership closure";
        SinkFund: Record "BBF Requisation Header";
        StoHeader: Record "Standing Order Header";
        EftApp: Record "Eft Transfer Header";
        DelegateGroupMemRetirements: Record "Delegate Group Memb Retirement";
        DelegateMeeting: Record "Delegates Minutes Header";
        GuaraSub: Record "Guarantors Substitution";
        //EmployerBulk: Record "Employer Salary/Checkoff Head";
        //MemberRejoin: Record "Member Rejoining Header";
        //LoanClearance: Record "Loan Clearance Header";
        PaymentsHeader: Record "Payments Header";
        Interbank: Record "InterBank Transfers";
        AtmApp: Record "ATM Applications";
        AtmLink: Record "ATM Linking Applications";
        BankersChequeApp: Record "Bankers Cheque Application";
        //FdLines: Record "Fixed Deposit Lines";
        //FileMvmtLines: Record "File Mvmt Lines";
        PaymentBoard: Record "Payments Header Board";
        StoreReq: Record "Store Requistion Header";
        OD: Record "Over Draft Authorisation";
        loanDibursementHeader: Record "Loan Disbursement Header";

    begin
        Case RecRef.Number of
            Database::"Savings Account Application":
                begin
                    RecRef.SetTable(SavingsApp);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", SavingsApp."No.", Database::"Savings Account Application", ApprovalEntryArgument, 0);

                end;
            Database::"Member Application":
                begin
                    RecRef.SetTable(MemberApp);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", MemberApp."No.", Database::"Member Application", ApprovalEntryArgument, 0);
                end;
            Database::Loans:
                begin
                    RecRef.SetTable(Loans);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", Loans."Loan No.", Database::Loans, ApprovalEntryArgument, Loans."Amount To Disburse");
                end;
            Database::"Reactivate/Deactivate Header":
                begin
                    RecRef.SetTable(MemberChange);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", MemberChange."No.", Database::"Reactivate/Deactivate Header", ApprovalEntryArgument, 0);
                end;
            Database::"Salary Header":
                begin
                    RecRef.SetTable(SalaryHeader);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", SalaryHeader.No, Database::"Salary Header", ApprovalEntryArgument, 0);
                end;
            Database::"Checkoff Header":
                begin
                    RecRef.SetTable(CheckoffHeader);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", CheckoffHeader."No.", Database::"Checkoff Header", ApprovalEntryArgument, 0);
                end;
            Database::"Account Transfer Header":
                begin
                    RecRef.SetTable(AccountTransfer);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", AccountTransfer.No, Database::"Account Transfer Header", ApprovalEntryArgument, 0);
                end;
            Database::"Member Withdrawal Notice":
                begin
                    RecRef.SetTable(Memwith);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", Memwith."No.", Database::"Member withdrawal Notice", ApprovalEntryArgument, 0);
                end;
            Database::"MemberShip Closure":
                begin
                    RecRef.SetTable(MemClosure);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", MemClosure."No.", Database::"Membership closure", ApprovalEntryArgument, 0);
                end;
            Database::"BBF Requisation Header":
                begin
                    RecRef.SetTable(SinkFund);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", SinkFund.No, Database::"BBF Requisation Header", ApprovalEntryArgument, 0);
                end;
            Database::"EFT Transfer Header":
                begin
                    RecRef.SetTable(EftApp);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", EFtApp."No.", Database::"EFT Transfer Header", ApprovalEntryArgument, 0);
                end;
            Database::"Standing Order Header":
                begin
                    RecRef.SetTable(StoHeader);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", StoHeader."No.", Database::"Standing Order Header", ApprovalEntryArgument, 0);
                end;
            Database::"Delegate Group Memb Retirement":
                begin
                    RecRef.SetTable(DelegateGroupMemRetirements);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", DelegateGroupMemRetirements.Code, Database::"Delegate Group Memb Retirement", ApprovalEntryArgument, 0);
                end;
            Database::"Delegates Minutes Header":
                begin
                    RecRef.SetTable(DelegateMeeting);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", DelegateMeeting.Code, Database::"Delegates Minutes Header", ApprovalEntryArgument, 0);
                end;
            Database::"Guarantors Substitution":
                begin
                    RecRef.SetTable(GuaraSub);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", GuaraSub."No.", Database::"Guarantors Substitution", ApprovalEntryArgument, 0);
                end;
            // Database::"Member Rejoining Header":
            //     begin
            //         RecRef.SetTable(MemberRejoin);
            //         InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", MemberRejoin."No.", Database::"Member Rejoining Header", ApprovalEntryArgument, 0);
            //     end;
            // Database::"Loan Clearance Header":
            //     begin
            //         RecRef.SetTable(LoanClearance);
            //         InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", LoanClearance."No.", Database::"Loan Clearance Header", ApprovalEntryArgument, 0);
            //     end;
            // Database::"Employer Salary/Checkoff Head":
            //     begin
            //         RecRef.SetTable(EmployerBulk);
            //         InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", EmployerBulk."No.", Database::"Employer Salary/Checkoff Head", ApprovalEntryArgument, 0);
            //     end;
            Database::"Payments Header":
                begin
                    RecRef.SetTable(PaymentsHeader);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", PaymentsHeader."No.", Database::"Payments Header", ApprovalEntryArgument, 0);
                end;
            Database::"InterBank Transfers":
                begin
                    RecRef.SetTable(Interbank);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", Interbank.No, Database::"InterBank Transfers", ApprovalEntryArgument, 0);
                end;
            Database::"ATM Applications":
                begin
                    RecRef.SetTable(AtmApp);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", AtmApp."No.", Database::"ATM Applications", ApprovalEntryArgument, 0);
                end;
            Database::"ATM Linking Applications":
                begin
                    RecRef.SetTable(AtmLink);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", AtmLink."No.", Database::"ATM Linking Applications", ApprovalEntryArgument, 0);
                end;
            Database::"Bankers Cheque Application":
                begin
                    RecRef.SetTable(BankersChequeApp);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", BankersChequeApp."No.", Database::"Bankers Cheque Application", ApprovalEntryArgument, 0);
                end;
            // Database::"Fixed Deposit Lines":
            //     begin
            //         RecRef.SetTable(FdLines);
            //         InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", FDLines."No.", Database::"Fixed Deposit Lines", ApprovalEntryArgument, 0);
            //     end;
            // Database::"File Mvmt Lines":
            //     begin
            //         RecRef.SetTable(FileMvmtLines);
            //         InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", Format(FileMvmtLines."Entry No."), Database::"File Mvmt Lines", ApprovalEntryArgument, 0);
            //     end;
            Database::"Payments Header Board":
                begin
                    RecRef.SetTable(PaymentBoard);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", PaymentBoard."Transaction No.", Database::"Payments Header Board", ApprovalEntryArgument, 0);
                end;
            Database::"Store Requistion Header":
                begin
                    RecRef.SetTable(StoreReq);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", StoreReq."No.", Database::"Store Requistion Header", ApprovalEntryArgument, 0);
                end;
            Database::"Over Draft Authorisation":
                begin
                    RecRef.SetTable(OD);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", OD."No.", Database::"Over Draft Authorisation", ApprovalEntryArgument, 0);
                end;
            Database::"Loan Disbursement Header":
                begin
                    RecRef.SetTable(loanDibursementHeader);
                    InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", loanDibursementHeader."No.", Database::"Loan Disbursement Header", ApprovalEntryArgument, loanDibursementHeader."Total Amount");
                end;


        End;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCreateApprReqForApprTypeWorkflowUserGroupOnBeforeMakeApprovalEntry', '', false, false)]
    local procedure OnCreateApprReqForApprTypeWorkflowUserGroupOnBeforeMakeApprovalEntry(WorkflowStepArgument: Record "Workflow Step Argument"; ApprovalEntryArgument: Record "Approval Entry"; ApproverId: Code[50]; var IsHandled: Boolean)

    var
        UserSetup: Record "User Setup";
        // FileMvmtLines: Record "File Mvmt Lines";
        MyRecRef: RecordRef;
        WorkflowUserGroupMember: Record "Workflow User Group Member";
        SequenceNo: Integer;
        ApprovalAmt: Decimal;
        WorkflowUserGroup: Record "Workflow User Group";
        NoWFUserGroupMembersErr: Label 'A workflow user group with at least one member must be set up.';
        WFUserGroupNotInSetupErr: Label 'The workflow user group member with user ID %1 does not exist in the Approval User Setup window.', Comment = 'The workflow user group member with user ID NAVUser does not exist in the Approval User Setup window.';
    begin

        SequenceNo := GetLastSequenceNo(ApprovalEntryArgument);
        ApprovalAmt := GetDocApprovalAmount(ApprovalEntryArgument);
        WorkflowUserGroup.GET(WorkflowStepArgument."Workflow User Group Code");

        //         CASE WorkflowUserGroup."Approval Limit type" OF
        //             WorkflowUserGroup."Approval Limit type"::"Approval Limits":
        //                 BEGIN



        //                     WITH WorkflowUserGroupMember DO BEGIN
        // #pragma warning restore AL0606
        //                         SETCURRENTKEY("Workflow User Group Code", "Sequence No.");
        //                         SETRANGE("Workflow User Group Code", WorkflowStepArgument."Workflow User Group Code");

        //                         IF NOT FINDSET THEN
        //                             ERROR(NoWFUserGroupMembersErr);

        //                         REPEAT
        //                             ApproverId := "User Name";
        //                             IF NOT UserSetup.GET(ApproverId) THEN
        //                                 ERROR(WFUserGroupNotInSetupErr, ApproverId);
        //                             IsHandled := false;
        //                             MakeApprovalEntry(ApprovalEntryArgument, "Sequence No.", ApproverId, WorkflowStepArgument, IsHandled);
        //                         UNTIL NEXT = 0;
        //                     END;
        //                     IsHandled := true;
        //                 END;

        //             WorkflowUserGroup."Approval Limit type"::"Credit Limits":
        //                 BEGIN
        //                     IsHandled := false;

        //                     WorkflowUserGroupMember.SETCURRENTKEY(WorkflowUserGroupMember."Workflow User Group Code", WorkflowUserGroupMember."Sequence No.");
        //                     WorkflowUserGroupMember.SETRANGE(WorkflowUserGroupMember."Workflow User Group Code", WorkflowStepArgument."Workflow User Group Code");

        //                     IF NOT WorkflowUserGroupMember.FINDSET THEN
        //                         ERROR(NoWFUserGroupMembersErr);
        //                     REPEAT
        //                         ApproverId := WorkflowUserGroupMember."User Name";
        //                         IF NOT UserSetup.GET(ApproverId) THEN
        //                             ERROR(WFUserGroupNotInSetupErr, ApproverId);

        //                         IF (ApprovalAmt >= WorkflowUserGroupMember."Minimum Amount") THEN
        //                             MakeApprovalEntry(ApprovalEntryArgument, SequenceNo + WorkflowUserGroupMember."Sequence No.", ApproverId, WorkflowStepArgument, IsHandled);


        //                     UNTIL WorkflowUserGroupMember.NEXT = 0;


        //                 END;


        //         end;
        //         //File movement create additional entry related to the receiver of the file
        //         case ApprovalEntryArgument."Table ID" of

        //             Database::"File Mvmt Lines":
        //                 begin
        //                     MyRecRef.Get(ApprovalEntryArgument."Record ID to Approve");
        //                     MyRecRef.GetTable(FileMvmtLines);
        //                     MakeApprovalEntry(ApprovalEntryArgument, SequenceNo + WorkflowUserGroupMember."Sequence No.", FileMvmtLines."To", WorkflowStepArgument, IsHandled);
        //                 end;

        //         end;
    end;

    local procedure GetLastSequenceNo(ApprovalEntryArgument: Record "Approval Entry"): Integer;
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        WITH ApprovalEntry DO BEGIN
            SETCURRENTKEY("Record ID to Approve", "Workflow Step Instance ID", "Sequence No.");
            SETRANGE("Table ID", ApprovalEntryArgument."Table ID");
            SETRANGE("Record ID to Approve", ApprovalEntryArgument."Record ID to Approve");
            SETRANGE("Workflow Step Instance ID", ApprovalEntryArgument."Workflow Step Instance ID");
            IF FINDLAST THEN
                EXIT("Sequence No.");
        END;
        EXIT(0);
    end;

    procedure MakeApprovalEntry(ApprovalEntryArgument: Record "Approval Entry"; SequenceNo: Integer; ApproverId: Code[50]; WorkflowStepArgument: Record "Workflow Step Argument"; var Ishandled: Boolean)
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        IsHandled := false;
        if IsHandled then
            exit;

        with ApprovalEntry do begin
            "Table ID" := ApprovalEntryArgument."Table ID";
            "Document Type" := ApprovalEntryArgument."Document Type";
            "Document No." := ApprovalEntryArgument."Document No.";
            "Salespers./Purch. Code" := ApprovalEntryArgument."Salespers./Purch. Code";
            "Sequence No." := SequenceNo;
            "Sender ID" := UserId;
            Amount := ApprovalEntryArgument.Amount;
            "Amount (LCY)" := ApprovalEntryArgument."Amount (LCY)";
            "Currency Code" := ApprovalEntryArgument."Currency Code";
            "Approver ID" := ApproverId;
            "Workflow Step Instance ID" := ApprovalEntryArgument."Workflow Step Instance ID";
            if ApproverId = UserId then
                Status := Status::Approved
            else
                Status := Status::Created;
            "Date-Time Sent for Approval" := CreateDateTime(Today, Time);
            "Last Date-Time Modified" := CreateDateTime(Today, Time);
            "Last Modified By User ID" := UserId;
            "Due Date" := CalcDate(WorkflowStepArgument."Due Date Formula", Today);

            case WorkflowStepArgument."Delegate After" of
                WorkflowStepArgument."Delegate After"::Never:
                    Evaluate("Delegation Date Formula", '');
                WorkflowStepArgument."Delegate After"::"1 day":
                    Evaluate("Delegation Date Formula", '<1D>');
                WorkflowStepArgument."Delegate After"::"2 days":
                    Evaluate("Delegation Date Formula", '<2D>');
                WorkflowStepArgument."Delegate After"::"5 days":
                    Evaluate("Delegation Date Formula", '<5D>');
                else
                    Evaluate("Delegation Date Formula", '');
            end;
            "Available Credit Limit (LCY)" := ApprovalEntryArgument."Available Credit Limit (LCY)";
            //SetApproverType(WorkflowStepArgument, ApprovalEntry);
            SetLimitType(WorkflowStepArgument, ApprovalEntry);
            "Record ID to Approve" := ApprovalEntryArgument."Record ID to Approve";
            "Approval Code" := ApprovalEntryArgument."Approval Code";
            IsHandled := false;
            if IsHandled then
                exit;
            Insert(true);
        end;
    end;

    local procedure SetLimitType(WorkflowStepArgument: Record "Workflow Step Argument"; var ApprovalEntry: Record "Approval Entry")
    begin
        case WorkflowStepArgument."Approver Limit Type" of
            WorkflowStepArgument."Approver Limit Type"::"Approver Chain",
            WorkflowStepArgument."Approver Limit Type"::"First Qualified Approver":
                ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"Approval Limits";
            WorkflowStepArgument."Approver Limit Type"::"Direct Approver":
                ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
            WorkflowStepArgument."Approver Limit Type"::"Specific Approver":
                ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
        end;

        if ApprovalEntry."Approval Type" = ApprovalEntry."Approval Type"::"Workflow User Group" then
            ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
    end;


    local procedure InitApprovalEntryArguments(DocType: Enum "Approval Document Type"; DocNo: Code[20]; TableID: Integer; var ApprovalEntryArgument: Record "Approval Entry"; AmountLCY: Decimal)
    begin
        ApprovalEntryArgument."Document Type" := DocType;
        ApprovalEntryArgument."Document No." := DocNo;
        ApprovalEntryArgument."Table ID" := TableID;
        ApprovalEntryArgument."Amount (LCY)" := AmountLCY;

    end;

    local procedure GetDocApprovalAmount(ApprovalEntryArgument: Record "Approval Entry"): Decimal;
    var

        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        ApprovalAmount: Decimal;
        ApprovalAmountLCY: Decimal;
        StaffAdv: Record "Staff Advance Header";
        StaffClaims: Record "Staff Claims Header";
        PaymentsHeader: Record "Payments Header";
        StaffAdvanceSurrenderHeader: Record "Staff Advance Surrender Header";
        InterBank: Record "InterBank Transfers";
        Amntt: Decimal;
        ApprovalAmt: Decimal;
        Loans: Record Loans;
    begin
        Amntt := 0;
        ApprovalAmt := 0;

        PaymentsHeader.RESET;
        PaymentsHeader.SETRANGE("No.", ApprovalEntryArgument."Document No.");
        IF PaymentsHeader.FIND('-') THEN BEGIN
            PaymentsHeader.CALCFIELDS(PaymentsHeader."Total Payment Amount LCY");
            Amntt := PaymentsHeader."Total Payment Amount LCY";
        END;

        StaffAdv.RESET;
        StaffAdv.SETRANGE("No.", ApprovalEntryArgument."Document No.");
        IF StaffAdv.FIND('-') THEN BEGIN
            StaffAdv.CALCFIELDS(StaffAdv."Total Net Amount LCY");
            Amntt := StaffAdv."Total Net Amount LCY";
        END;

        StaffAdvanceSurrenderHeader.RESET;
        StaffAdvanceSurrenderHeader.SETRANGE(No, ApprovalEntryArgument."Document No.");
        IF StaffAdvanceSurrenderHeader.FIND('-') THEN BEGIN
            StaffAdvanceSurrenderHeader.CALCFIELDS(StaffAdvanceSurrenderHeader."Amount Surrendered LCY");
            Amntt := StaffAdvanceSurrenderHeader."Amount Surrendered LCY";
        END;

        PurchaseHeader.RESET;
        PurchaseHeader.SETRANGE("No.", ApprovalEntryArgument."Document No.");
        IF PurchaseHeader.FIND('-') THEN BEGIN
            CalcPurchaseDocAmount(PurchaseHeader, ApprovalAmount, ApprovalAmountLCY);
            Amntt := ApprovalAmountLCY;
        END;


        StaffClaims.RESET;
        StaffClaims.SETRANGE("No.", ApprovalEntryArgument."Document No.");
        IF StaffClaims.FIND('-') THEN BEGIN
            StaffClaims.CALCFIELDS(StaffClaims."Total Net Amount LCY");
            Amntt := StaffClaims."Total Net Amount LCY";
        END;

        Loans.Reset();
        Loans.SetRange("Loan No.", ApprovalEntryArgument."Document No.");
        if Loans.Find('-') then begin
            Amntt := Loans."Approved Amount";
        end;


        EXIT(Amntt);
    end;

    procedure CalcPurchaseDocAmount(PurchaseHeader: Record "Purchase Header"; var ApprovalAmount: Decimal; var ApprovalAmountLCY: Decimal);
    var
        TempPurchaseLine: Record "Purchase Line" temporary;
        TotalPurchaseLine: Record "Purchase Line";
        TotalPurchaseLineLCY: Record "Purchase Line";
        PurchPost: Codeunit "Purch.-Post";
        TempAmount: Decimal;
        VAtText: Text[30];
    begin
        PurchaseHeader.CalcInvDiscForHeader;
        PurchPost.GetPurchLines(PurchaseHeader, TempPurchaseLine, 0);
        CLEAR(PurchPost);
        PurchPost.SumPurchLinesTemp(
          PurchaseHeader, TempPurchaseLine, 0, TotalPurchaseLine, TotalPurchaseLineLCY,
          TempAmount, VAtText);
        ApprovalAmount := TotalPurchaseLine.Amount;
        ApprovalAmountLCY := TotalPurchaseLineLCY.Amount;
    end;

    procedure GetApproverID(Vari: Variant): Code[50]
    var
        ApprovalEntry: Record "Approval Entry";
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Vari);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Record ID to Approve", RecRef.RecordId);
        if ApprovalEntry.FindFirst() then
            exit(ApprovalEntry."Approver ID")
        else
            exit('');
    end;

    procedure GetApproversID(Vari: Variant): Code[50]
    var
        ApprovalEntry: Record "Approval Entry";
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Vari);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Record ID to Approve", RecRef.RecordId);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
        if ApprovalEntry.FindFirst() then
            exit(ApprovalEntry."Approver ID")
        else
            exit('');
    end;


}

