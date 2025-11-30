#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532313 "Salary Header"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Salary Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field("Payment Type"; Rec."Payment Type")
                {
                    ApplicationArea = All;
                    Editable = DocNo;
                }
                field("Source Transaction Type"; Rec."Source Transaction Type")
                {
                    ApplicationArea = All;
                    Caption = 'Source Transaction Charge';
                    Editable = DocNo;
                }
                field("Destination Transaction Type"; Rec."Destination Transaction Type")
                {
                    ApplicationArea = All;
                    Caption = 'Destination Transaction Charge';
                    Editable = TransType;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                    Editable = AccType;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                    Editable = AccNo;
                }
                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = All;
                    Editable = DocNo;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = Rmarks;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Scheduled Amount"; Rec."Scheduled Amount")
                {
                    ApplicationArea = All;
                }
                field("Total Count"; Rec."Total Count")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                    Editable = EmployerC;
                    Visible = false;
                }
                field("Last Loan Issue Date"; Rec."Last Loan Issue Date")
                {
                    ApplicationArea = All;
                    Editable = LastloanDate;
                }
                field("Special Loan Cut off Date"; Rec."Special Loan Cut off Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Income Type"; Rec."Income Type")
                {
                    ApplicationArea = All;
                    Editable = IncType;
                }
                field("Posting date"; Rec."Posting date")
                {
                    ApplicationArea = All;
                    Editable = Pdate;
                }
                field("Recovery priority"; Rec."Recovery priorityyy")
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
                group("Other Payments")
                {
                    field("Other Charges Type"; Rec."Other Charges Type")
                    {
                        ApplicationArea = All;
                    }
                    field("External payments Account Type"; Rec."External payments Account Type")
                    {
                        ApplicationArea = All;
                    }
                    field("External payments Account No"; Rec."External payments Account No")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            part(Control17; "Salary Lines")
            {
                SubPageLink = "Salary Header No." = field(No);
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Import Payments")
            {
                ApplicationArea = All;
                Caption = 'Import Salaries';
                Image = Import;
                Promoted = true;
                RunObject = XMLport "Import Salaries";

                trigger OnAction()
                begin



                    /*
                    RcptBufLines.RESET;
                    RcptBufLines.SETRANGE(RcptBufLines."Receipt Header No",No);
                    IF RcptBufLines.FIND('-') THEN
                    RcptBufLines.DELETEALL;
                    */

                end;
            }
            group(Process)
            {
                Caption = 'Process';
                action(Print)
                {
                    ApplicationArea = All;
                    Image = ConfirmAndPrint;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.Reset;
                        Rec.SetFilter(Rec.No, Rec.No);
                        Report.Run(39004332, true, true, Rec);
                    end;
                }
                action(Validate)
                {
                    ApplicationArea = All;
                    Image = Translation;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        SalaryLines: Record "Salary Lines";
                        SavingsAccounts: Record "Savings Accounts";
                        StrMenuTxt: label '&Staff No.,&Account No.,&ID No';
                        Selection: Integer;
                    begin
                        //TESTFIELD("Employer Code");

                        Selection := StrMenu(StrMenuTxt, 2);

                        if Selection = 0 then
                            exit;

                        if Selection = 1 then begin
                            SalaryLines.Reset;
                            SalaryLines.SetRange(SalaryLines."Salary Header No.", Rec.No);
                            if SalaryLines.Find('-') then begin
                                repeat
                                    SavingsAccounts.Reset;
                                    SavingsAccounts.SetFilter(SavingsAccounts."Employer Code", Rec."Employer Code");
                                    SavingsAccounts.SetRange(SavingsAccounts."Payroll/Staff No./Farm No.", SalaryLines."Staff No.");
                                    SavingsAccounts.SetFilter(SavingsAccounts."Loan Disbursement Account", '%1', true);
                                    if SavingsAccounts.Find('-') then begin

                                        SalaryLines."Account Not Found" := false;
                                        SalaryLines.Modify;

                                        if SavingsAccounts."Payroll/Staff No./Farm No." <> '' then begin
                                            SalaryLines."Account No." := SavingsAccounts."No.";
                                            if SavingsAccounts.Blocked <> SavingsAccounts.Blocked::" " then
                                                SalaryLines."Blocked Accounts" := true
                                            else
                                                SalaryLines."Blocked Accounts" := false;

                                            SalaryLines."ID No." := SavingsAccounts."ID No.";
                                            SalaryLines."Account No." := SavingsAccounts."No.";
                                            SalaryLines.Status := SavingsAccounts.Status;
                                            SalaryLines."Employer Code" := SavingsAccounts."Employer Code";
                                            SalaryLines."Global Dimension 1 Code" := SavingsAccounts."Global Dimension 1 Code";
                                            SalaryLines."Global Dimension 2 Code" := SavingsAccounts."Global Dimension 2 Code";
                                        end else
                                            SalaryLines."Account Not Found" := true;
                                        SalaryLines.Modify;
                                    end else
                                        SalaryLines."Account Not Found" := true;
                                    SalaryLines.Modify;

                                until SalaryLines.Next = 0;
                            end;
                        end;

                        if Selection = 2 then begin
                            SalaryLines.Reset;
                            SalaryLines.SetRange(SalaryLines."Salary Header No.", Rec.No);
                            if SalaryLines.Find('-') then begin

                                repeat
                                    SavingsAccounts.Reset;
                                    //SavingsAccounts.SETFILTER(SavingsAccounts."Employer Code","Employer Code");
                                    SavingsAccounts.SetRange(SavingsAccounts."No.", SalaryLines."Account No.");
                                    //SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                                    if SavingsAccounts.Find('-') then begin


                                        SalaryLines."Account Not Found" := false;
                                        SalaryLines.Modify;

                                        if SavingsAccounts.Blocked <> SavingsAccounts.Blocked::" " then
                                            SalaryLines."Blocked Accounts" := true
                                        else
                                            SalaryLines."Blocked Accounts" := false;


                                        SalaryLines."ID No." := SavingsAccounts."ID No.";
                                        SalaryLines."Staff No." := SavingsAccounts."Payroll/Staff No./Farm No.";
                                        SalaryLines.Status := SavingsAccounts.Status;
                                        SalaryLines."Employer Code" := SavingsAccounts."Employer Code";
                                        SalaryLines."Global Dimension 1 Code" := SavingsAccounts."Global Dimension 1 Code";
                                        SalaryLines."Global Dimension 2 Code" := SavingsAccounts."Global Dimension 2 Code";

                                    end else
                                        SalaryLines."Account Not Found" := true;
                                    SalaryLines.Modify;
                                until SalaryLines.Next = 0;
                            end;
                        end;

                        if Selection = 3 then begin
                            SalaryLines.Reset;
                            SalaryLines.SetRange(SalaryLines."Salary Header No.", Rec.No);
                            if SalaryLines.Find('-') then begin
                                repeat


                                    SavingsAccounts.Reset;
                                    SavingsAccounts.SetFilter(SavingsAccounts."Employer Code", Rec."Employer Code");
                                    SavingsAccounts.SetRange(SavingsAccounts."ID No.", SalaryLines."ID No.");
                                    SavingsAccounts.SetFilter(SavingsAccounts."Loan Disbursement Account", '%1', true);
                                    if SavingsAccounts.Find('-') then begin

                                        SalaryLines."Account Not Found" := false;
                                        SalaryLines.Modify;


                                        if SavingsAccounts."ID No." <> '' then begin

                                            if SavingsAccounts.Blocked <> SavingsAccounts.Blocked::" " then
                                                SalaryLines."Blocked Accounts" := true
                                            else
                                                SalaryLines."Blocked Accounts" := false;

                                            SalaryLines."Account No." := SavingsAccounts."No.";
                                            SalaryLines."Staff No." := SavingsAccounts."Payroll/Staff No./Farm No.";
                                            SalaryLines.Status := SavingsAccounts.Status;
                                            SalaryLines."Employer Code" := SavingsAccounts."Employer Code";
                                            SalaryLines."Global Dimension 1 Code" := SavingsAccounts."Global Dimension 1 Code";
                                            SalaryLines."Global Dimension 2 Code" := SavingsAccounts."Global Dimension 2 Code";
                                        end else
                                            SalaryLines."Account Not Found" := true;
                                        SalaryLines.Modify;
                                    end else
                                        SalaryLines."Account Not Found" := true;
                                    SalaryLines.Modify;

                                until SalaryLines.Next = 0;
                            end;
                        end;


                        Rec.Validated := true;
                        Rec.Modify;
                        Message('Salary Lines Validated sucessfully');
                    end;
                }
                action("Check for Mutiple Payments")
                {
                    ApplicationArea = All;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        SalaryLines: Record "Salary Lines";
                    begin

                        SalaryLines.Reset;
                        SalaryLines.SetRange(SalaryLines."Salary Header No.", Rec.No);
                        if SalaryLines.Find('-') then
                            Report.Run(39004272, true, false, SalaryLines);
                    end;
                }
                action("Unblock Accounts")
                {
                    ApplicationArea = All;
                    Image = UndoCategory;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec.Posted, false);
                        if not Confirm('Are you sure you want to unblock blocked accounts for salaries') then exit;
                        SalaryLines.Reset;
                        SalaryLines.SetRange(SalaryLines."Salary Header No.", Rec.No);
                        if SalaryLines.Find('-') then begin
                            repeat
                                SavingsAccounts.Reset;
                                SavingsAccounts.SetRange("Member No.", SalaryLines."Member No.");
                                SavingsAccounts.SetFilter(Blocked, '<>%1', SavingsAccounts.Blocked::" ");
                                //SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                                if SavingsAccounts.Find('-') then begin
                                    //END;
                                    repeat
                                        if (SavingsAccounts.Blocked <> SavingsAccounts.Blocked::" ")/* OR
                                (SavingsAccounts.Status<>SavingsAccounts.Status::Active)*/ then begin
                                            //Members.GET(SavingsAccounts."Member No.");// THEN BEGIN
                                            SavingsAccounts.Status := SavingsAccounts.Status::Active;
                                            SavingsAccounts.Blocked := SavingsAccounts.Blocked::" ";
                                            SavingsAccounts."Block Reason" := 'For payments -' + Rec.Remarks;
                                            SavingsAccounts.Modify;
                                        end;
                                    until SavingsAccounts.Next = 0;
                                end;

                                SavingsAccountsII.Reset;
                                SavingsAccountsII.SetRange("Member No.", SalaryLines."Member No.");
                                SavingsAccountsII.SetFilter(Status, '<>%1', SavingsAccountsII.Status::Active);
                                //SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                                if SavingsAccountsII.Find('-') then begin
                                    //END;
                                    repeat
                                        if (SavingsAccountsII.Status <> SavingsAccountsII.Status::Active)/* OR
                                (SavingsAccounts.Status<>SavingsAccounts.Status::Active)*/ then begin
                                            //Members.GET(SavingsAccounts."Member No.");// THEN BEGIN
                                            SavingsAccountsII.Status := SavingsAccountsII.Status::Active;
                                            SavingsAccountsII.Blocked := SavingsAccountsII.Blocked::" ";
                                            SavingsAccountsII."Block Reason" := 'For payments -' + Rec.Remarks;
                                            SavingsAccountsII.Modify;
                                        end;
                                    until SavingsAccountsII.Next = 0;
                                end;


                            until SalaryLines.Next = 0;
                        end;
                        Message('Accounts Unblocked');

                    end;
                }
            }
            group(ActionGroup22)
            {
                Caption = 'Post';
                action(Post)
                {
                    ApplicationArea = All;
                    Image = Post;
                    Promoted = true;

                    trigger OnAction()
                    var
                        SaccoT: Codeunit "Sacco Transactions";
                    begin
                        if Rec."Payment Type" = Rec."payment type"::" " then
                            Error('Kindly Select payment type');
                        if Rec.Status <> Rec.Status::Approved then
                            Error('The salary batch has not been approved');


                        ProductFactory.Reset;
                        ProductFactory.SetFilter("Product Posting Group", 'LOANS');
                        ProductFactory.SetFilter("Product Class Type", 'Loan');
                        if ProductFactory.Find('-') then begin
                            repeat
                                if (Rec."Recovery priorityyy" = Rec."recovery priorityyy"::L21) then begin
                                    if ProductFactory."Product ID" = 'L08' then begin
                                        ProductFactory."Recovery Priority" := 0;
                                    end;
                                    if ProductFactory."Product ID" = 'L21' then begin
                                        ProductFactory."Recovery Priority" := 1;
                                    end;
                                    //ProductFactory.MODIFY;
                                end else if (Rec."Recovery priorityyy" = Rec."recovery priorityyy"::L08) then begin

                                    if ProductFactory."Product ID" = 'L21' then begin
                                        ProductFactory."Recovery Priority" := 0;
                                    end;
                                    if ProductFactory."Product ID" = 'L08' then begin
                                        ProductFactory."Recovery Priority" := 1;
                                    end;

                                    //END;
                                end;
                                ProductFactory.Modify;
                            until ProductFactory.Next = 0;


                        end;
                        SaccoT.PostSalary(Rec);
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
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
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
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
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
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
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
                        if Rec."Payment Type" = Rec."payment type"::" " then
                            Error('Kindly Select payment type');
                        if Rec.Status <> Rec.Status::Open then
                            Error(DocMustbeOpen);

                        Rec.TestField(Rec."Destination Transaction Type");
                        Rec.TestField(Rec."Document No");
                        Rec.TestField(Rec.Remarks);
                        Rec.TestField(Rec.Amount);
                        //TESTFIELD("Employer Code");
                        Rec.TestField(Rec."Posting date");
                        Rec.TestField(Rec."Last Loan Issue Date");

                        if Rec.Validated = false then
                            Error('Kinldy validate the salary batch before proceeding');

                        if Rec."Mutiple Salaries Checked" = false then
                            Error('Kindly check for multiple salaries before proceeding');


                        SalaryLines.Reset;
                        SalaryLines.SetRange(SalaryLines."Salary Header No.", Rec.No);
                        if SalaryLines.Find('-') then begin
                            repeat
                                if SalaryLines."Account Not Found" = true then begin
                                    Error('Kinldy reconcile all the unfound accounts for this employer before proceeding');
                                end;
                            until
                            SalaryLines.Next = 0;
                        end;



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

                        if Rec.Status <> Rec.Status::Pending then
                            Error(DocMustbePending);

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

                        approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin

        if Rec.Status <> Rec.Status::Open then
            CurrPage.Editable := false;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
        UpdateControl;

        if Rec.Status <> Rec.Status::Open then
            CurrPage.Editable := false;
    end;

    trigger OnInit()
    begin
        UpdateControl;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin

        if Rec.Status <> Rec.Status::Open then
            CurrPage.Editable := false;
    end;

    trigger OnOpenPage()
    begin
        if Rec.Status <> Rec.Status::Open then
            CurrPage.Editable := false;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        TransType: Boolean;
        AccType: Boolean;
        AccNo: Boolean;
        DocNo: Boolean;
        Rmarks: Boolean;
        Amnt: Boolean;
        EmployerC: Boolean;
        IncType: Boolean;
        Pdate: Boolean;
        SalaryLines: Record "Salary Lines";
        LastloanDate: Boolean;
        SavingsAccounts: Record "Savings Accounts";
        SavingsAccountsII: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;


    procedure UpdateControl()
    begin




        if Rec.Status = Rec.Status::Open then begin
            AccNo := true;
            TransType := true;
            AccType := true;
            DocNo := true;
            Rmarks := true;
            Amnt := true;
            EmployerC := true;
            Pdate := true;
            IncType := true;
            LastloanDate := true;

        end;


        if Rec.Status = Rec.Status::Pending then begin
            AccNo := false;
            TransType := false;
            AccType := false;
            DocNo := false;
            Rmarks := false;
            Amnt := false;
            EmployerC := false;
            Pdate := false;
            IncType := false;
            LastloanDate := false;

        end;


        if Rec.Status = Rec.Status::Rejected then begin
            AccNo := false;
            TransType := false;
            AccType := false;
            DocNo := false;
            Rmarks := false;
            Amnt := false;
            EmployerC := false;
            Pdate := false;
            IncType := false;
            LastloanDate := false;
        end;

        if Rec.Status = Rec.Status::Approved then begin
            AccNo := false;
            TransType := false;
            AccType := false;
            DocNo := false;
            Rmarks := false;
            Amnt := false;
            EmployerC := false;
            Pdate := false;
            IncType := false;
            LastloanDate := false;

        end;
    end;
}

