#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532600 "loan recovery header1"
{
    PageType = Card;
    SourceTable = "Loan Recovery Header1";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("Recovery Code"; Rec."Recovery Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control7; "Loan Recovery Lines1")
            {
                SubPageLink = "Recovery Code" = field("Recovery Code");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Import Loan recoveries")
            {
                ApplicationArea = All;
                Caption = 'Import Loan recoveries';
                Image = Import;
                Promoted = true;
                RunObject = XMLport "Import Loans";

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
                    Visible = false;

                    trigger OnAction()
                    begin
                        /*RESET;
                        SETFILTER(No,No);
                        REPORT.RUN(39004332,TRUE,TRUE,Rec);
                        */

                    end;
                }
                action(Validate)
                {
                    ApplicationArea = All;
                    Image = Translation;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = false;

                    trigger OnAction()
                    var
                        SalaryLines: Record "Salary Lines";
                        SavingsAccounts: Record "Savings Accounts";
                        StrMenuTxt: label '&Staff No.,&Account No.,&ID No';
                        Selection: Integer;
                    begin
                        //TESTFIELD("Employer Code");

                        /*Selection:= STRMENU(StrMenuTxt,2);
                        
                        IF Selection =0 THEN
                          EXIT;
                        
                        IF Selection =1 THEN BEGIN
                        SalaryLines.RESET;
                        SalaryLines.SETRANGE(SalaryLines."Salary Header No.",No);
                        IF SalaryLines.FIND('-') THEN BEGIN
                          REPEAT
                            SavingsAccounts.RESET;
                            SavingsAccounts.SETFILTER(SavingsAccounts."Employer Code","Employer Code");
                            SavingsAccounts.SETRANGE(SavingsAccounts."Payroll/Staff No./Farm No.",SalaryLines."Staff No.");
                            SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                            IF SavingsAccounts.FIND('-') THEN BEGIN
                        
                               SalaryLines."Account Not Found":=FALSE;
                              SalaryLines.MODIFY;
                        
                              IF SavingsAccounts."Payroll/Staff No./Farm No."<>'' THEN BEGIN
                              SalaryLines."Account No.":=SavingsAccounts."No.";
                              IF SavingsAccounts.Blocked <> SavingsAccounts.Blocked::" " THEN
                                SalaryLines."Blocked Accounts":=TRUE
                              ELSE
                                SalaryLines."Blocked Accounts":=FALSE;
                        
                              SalaryLines."ID No.":=SavingsAccounts."ID No.";
                              SalaryLines."Account No.":=SavingsAccounts."No.";
                              SalaryLines.Status:=SavingsAccounts.Status;
                              SalaryLines."Employer Code":=SavingsAccounts."Employer Code";
                              SalaryLines."Global Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
                              SalaryLines."Global Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
                               END ELSE
                               SalaryLines."Account Not Found":=TRUE;
                                  SalaryLines.MODIFY;
                              END ELSE
                              SalaryLines."Account Not Found":=TRUE;
                                  SalaryLines.MODIFY;
                        
                            UNTIL SalaryLines.NEXT=0;
                        END;
                        END;
                        
                        IF Selection =2 THEN BEGIN
                        SalaryLines.RESET;
                        SalaryLines.SETRANGE(SalaryLines."Salary Header No.",No);
                        IF SalaryLines.FIND('-') THEN BEGIN
                        
                          REPEAT
                            SavingsAccounts.RESET;
                            //SavingsAccounts.SETFILTER(SavingsAccounts."Employer Code","Employer Code");
                            SavingsAccounts.SETRANGE(SavingsAccounts."No.",SalaryLines."Account No.");
                            //SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                            IF SavingsAccounts.FIND('-') THEN BEGIN
                        
                        
                              SalaryLines."Account Not Found":=FALSE;
                              SalaryLines.MODIFY;
                        
                              IF SavingsAccounts.Blocked <> SavingsAccounts.Blocked::" " THEN
                                SalaryLines."Blocked Accounts":=TRUE
                              ELSE
                                SalaryLines."Blocked Accounts":=FALSE;
                        
                        
                              SalaryLines."ID No.":=SavingsAccounts."ID No.";
                              SalaryLines."Staff No.":=SavingsAccounts."Payroll/Staff No./Farm No.";
                              SalaryLines.Status:=SavingsAccounts.Status;
                              SalaryLines."Employer Code":=SavingsAccounts."Employer Code";
                              SalaryLines."Global Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
                              SalaryLines."Global Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
                        
                              END ELSE
                                  SalaryLines."Account Not Found":=TRUE;
                                  SalaryLines.MODIFY;
                            UNTIL SalaryLines.NEXT=0;
                        END;
                        END;
                        
                        IF Selection =3 THEN BEGIN
                        SalaryLines.RESET;
                        SalaryLines.SETRANGE(SalaryLines."Salary Header No.",No);
                        IF SalaryLines.FIND('-') THEN BEGIN
                          REPEAT
                        
                        
                            SavingsAccounts.RESET;
                            SavingsAccounts.SETFILTER(SavingsAccounts."Employer Code","Employer Code");
                            SavingsAccounts.SETRANGE(SavingsAccounts."ID No.",SalaryLines."ID No.");
                            SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                            IF SavingsAccounts.FIND('-') THEN BEGIN
                        
                              SalaryLines."Account Not Found":=FALSE;
                              SalaryLines.MODIFY;
                        
                        
                              IF SavingsAccounts."ID No."<>'' THEN BEGIN
                        
                              IF SavingsAccounts.Blocked <> SavingsAccounts.Blocked::" " THEN
                                SalaryLines."Blocked Accounts":=TRUE
                              ELSE
                                SalaryLines."Blocked Accounts":=FALSE;
                        
                              SalaryLines."Account No.":=SavingsAccounts."No.";
                              SalaryLines."Staff No.":=SavingsAccounts."Payroll/Staff No./Farm No.";
                              SalaryLines.Status:=SavingsAccounts.Status;
                              SalaryLines."Employer Code":=SavingsAccounts."Employer Code";
                              SalaryLines."Global Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
                              SalaryLines."Global Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
                              END ELSE
                              SalaryLines."Account Not Found":=TRUE;
                                  SalaryLines.MODIFY;
                              END ELSE
                        
                                  SalaryLines."Account Not Found":=TRUE;
                                  SalaryLines.MODIFY;
                        
                            UNTIL SalaryLines.NEXT=0;
                        END;
                        END;
                        
                        
                        Validated:=TRUE;
                        MODIFY;
                        MESSAGE('Salary Lines Validated sucessfully');
                        */

                    end;
                }
                action("Check for Mutiple Payments")
                {
                    ApplicationArea = All;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    Visible = false;

                    trigger OnAction()
                    var
                        SalaryLines: Record "Salary Lines";
                    begin
                        /*
                        SalaryLines.RESET;
                        SalaryLines.SETRANGE(SalaryLines."Salary Header No.",No);
                        IF SalaryLines.FIND('-') THEN
                        REPORT.RUN(39004272,TRUE,FALSE,SalaryLines);
                        */

                    end;
                }
                action("Unblock Accounts")
                {
                    ApplicationArea = All;
                    Image = UndoCategory;
                    Promoted = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        /*TESTFIELD(Posted,FALSE);
                        IF NOT CONFIRM('Are you sure you want to unblock blocked accounts for salaries') THEN EXIT;
                        SalaryLines.RESET;
                        SalaryLines.SETRANGE(SalaryLines."Salary Header No.",No);
                        IF SalaryLines.FIND('-') THEN BEGIN
                          REPEAT
                            SavingsAccounts.RESET;
                            SavingsAccounts.SETRANGE("Member No.",SalaryLines."Member No.");
                            SavingsAccounts.SETFILTER(Blocked,'<>%1',SavingsAccounts.Blocked::" ");
                            //SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                            IF SavingsAccounts.FIND('-') THEN BEGIN
                              //END;
                             REPEAT
                              IF (SavingsAccounts.Blocked<>SavingsAccounts.Blocked::" "){ OR
                                (SavingsAccounts.Status<>SavingsAccounts.Status::Active)} THEN BEGIN
                              //Members.GET(SavingsAccounts."Member No.");// THEN BEGIN
                              SavingsAccounts.Status:=SavingsAccounts.Status::Active;
                              SavingsAccounts.Blocked:=SavingsAccounts.Blocked::" ";
                              SavingsAccounts."Block Reason":='For payments -'+Remarks;
                              SavingsAccounts.MODIFY;
                              END;
                              UNTIL SavingsAccounts.NEXT=0;
                              END;
                        
                        SavingsAccountsII.RESET;
                            SavingsAccountsII.SETRANGE("Member No.",SalaryLines."Member No.");
                            SavingsAccountsII.SETFILTER(Status,'<>%1',SavingsAccountsII.Status::Active);
                            //SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
                            IF SavingsAccountsII.FIND('-') THEN BEGIN
                              //END;
                             REPEAT
                              IF (SavingsAccountsII.Status<>SavingsAccountsII.Status::Active){ OR
                                (SavingsAccounts.Status<>SavingsAccounts.Status::Active)} THEN BEGIN
                              //Members.GET(SavingsAccounts."Member No.");// THEN BEGIN
                              SavingsAccountsII.Status:=SavingsAccountsII.Status::Active;
                              SavingsAccountsII.Blocked:=SavingsAccountsII.Blocked::" ";
                              SavingsAccountsII."Block Reason":='For payments -'+Remarks;
                              SavingsAccountsII.MODIFY;
                              END;
                              UNTIL SavingsAccountsII.NEXT=0;
                              END;
                        
                        
                              UNTIL SalaryLines.NEXT=0;
                              END;
                        MESSAGE('Accounts Unblocked');
                        */

                    end;
                }
            }
            group(ActionGroup19)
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
                        if Rec.Posted = true then begin Error('Recoveries already Posted.'); end;
                        SaccoT.Loanautorecovery(Rec."Recovery Code");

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
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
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
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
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
                    Visible = false;
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Send A&pproval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /*IF "Payment Type"="Payment Type"::" " THEN
                          ERROR('Kindly Select payment type');
                         IF Status<>Status::Open THEN
                              ERROR(DocMustbeOpen);
                        
                        TESTFIELD("Destination Transaction Type");
                        TESTFIELD("Document No");
                        TESTFIELD(Remarks);
                        TESTFIELD(Amount);
                        //TESTFIELD("Employer Code");
                        TESTFIELD("Posting date");
                        TESTFIELD("Last Loan Issue Date");
                        
                        IF Validated=FALSE THEN
                          ERROR('Kinldy validate the salary batch before proceeding');
                        
                        IF "Mutiple Salaries Checked"=FALSE THEN
                          ERROR('Kindly check for multiple salaries before proceeding');
                        
                        
                        SalaryLines.RESET;
                        SalaryLines.SETRANGE(SalaryLines."Salary Header No.",No);
                        IF SalaryLines.FIND('-') THEN BEGIN
                          REPEAT
                            IF SalaryLines."Account Not Found"=TRUE THEN BEGIN
                              ERROR('Kinldy reconcile all the unfound accounts for this employer before proceeding');
                              END;
                                UNTIL
                          SalaryLines.NEXT=0;
                          END;
                        
                        
                        
                        VarVariant := Rec;
                        IF CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) THEN
                          CustomApprovals.OnSendDocForApproval(VarVariant);
                          */

                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Approval Re&quest';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category9;
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /*
                          IF Status<>Status::Pending THEN
                              ERROR(DocMustbePending);
                        
                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                        */

                    end;
                }
                action(Approvals)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        approvalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        //approvalsMgmt.OpenApprovalEntriesPage(RECORDID);
                    end;
                }
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        if Rec.Posted = true then begin Error('You can Edit Posted Recoveries'); end;
    end;

    var
        Edit: Boolean;

    //TODO local procedure Editable()
    // begin
    //     if Rec.Posted = true then begin
    //         Edit := true;
    //     end;
    // end;
}

