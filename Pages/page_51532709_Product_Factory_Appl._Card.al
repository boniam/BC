#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532709 "Product Factory Appl. Card"
{
    PageType = Card;
    SourceTable = "Product Factory Application";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = DocumentEdit;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field("Product ID"; Rec."Product ID")
                {
                    ApplicationArea = All;
                }
                field("Product Description"; Rec."Product Description")
                {
                    ApplicationArea = All;
                }
                field("Product Class Type"; Rec."Product Class Type")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        DocumentControl;
                    end;
                }
                field("Min. Customer Age"; Rec."Min. Customer Age")
                {
                    ApplicationArea = All;
                }
                field("Max.Customer Age"; Rec."Max.Customer Age")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate (Min.)"; Rec."Interest Rate (Min.)")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate (Max.)"; Rec."Interest Rate (Max.)")
                {
                    ApplicationArea = All;
                    Editable = InterestEdit;
                }
                field("Dormancy Period"; Rec."Dormancy Period")
                {
                    ApplicationArea = All;
                }
                field("Customer Segment"; Rec."Customer Segment")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Account No. Prefix"; Rec."Account No. Prefix")
                {
                    ApplicationArea = All;
                }
                field("Account No. Suffix"; Rec."Account No. Suffix")
                {
                    ApplicationArea = All;
                }
                field("Statement Charge"; Rec."Statement Charge")
                {
                    ApplicationArea = All;
                }
                field("Closure Fee"; Rec."Closure Fee")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                    Caption = 'Applicable To member category';
                }
            }
            group(Financials)
            {
                Editable = DocumentEdit;
                Visible = FinancialsVisible;
                field(Currency; Rec.Currency)
                {
                    ApplicationArea = All;
                }
                field("Product Posting Group"; Rec."Product Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Loan  Account [G/L]"; Rec."Loan  Account [G/L]")
                {
                    ApplicationArea = All;
                }
                field("Loan Interest Account [G/L]"; Rec."Loan Interest Account [G/L]")
                {
                    ApplicationArea = All;
                }
                field("Loan Receivable Account[G/L]"; Rec."Loan Receivable Account[G/L]")
                {
                    ApplicationArea = All;
                }
                field("Bill Account"; Rec."Bill Account")
                {
                    ApplicationArea = All;
                }
                field("Billed Account"; Rec."Billed Account")
                {
                    ApplicationArea = All;
                }
                field("Penalty Paid Account"; Rec."Penalty Paid Account")
                {
                    ApplicationArea = All;
                }
            }
            group("Savings Product")
            {
                Editable = DocumentEdit;
                Visible = SavingsProductVisible;
                field("Loan Disbursement Account"; Rec."Loan Disbursement Account")
                {
                    ApplicationArea = All;
                }
                field("Product Category"; Rec."Product Category")
                {
                    ApplicationArea = All;
                }
                field("Auto Open Account"; Rec."Auto Open Account")
                {
                    ApplicationArea = All;
                }
                field("Loan Security Inclination"; Rec."Loan Security Inclination")
                {
                    ApplicationArea = All;
                }
                field("Allow Multiple Accounts"; Rec."Allow Multiple Accounts")
                {
                    ApplicationArea = All;
                }
                field("Minimum Contribution"; Rec."Minimum Contribution")
                {
                    ApplicationArea = All;
                }
                field("Minimum Balance"; Rec."Minimum Balance")
                {
                    ApplicationArea = All;
                }
                field(Notice; Rec.Notice)
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Interval"; Rec."Withdrawal Interval")
                {
                    ApplicationArea = All;
                }
                field("Maximum No. of Withdrawal"; Rec."Maximum No. of Withdrawal")
                {
                    ApplicationArea = All;
                }
                field("Earns Interest"; Rec."Earns Interest")
                {
                    ApplicationArea = All;
                }
                field("Interest Calc Min Balance"; Rec."Interest Calc Min Balance")
                {
                    ApplicationArea = All;
                }
                field("Interest Expense Account"; Rec."Interest Expense Account")
                {
                    ApplicationArea = All;
                }
                field("Interest Payable Account"; Rec."Interest Payable Account")
                {
                    ApplicationArea = All;
                }
                field("Suspend Interest Account [G/L]"; Rec."Suspend Interest Account [G/L]")
                {
                    ApplicationArea = All;
                }
                field("Dividend Calc. Method"; Rec."Dividend Calc. Method")
                {
                    ApplicationArea = All;
                }
                field("Withholding Tax Account"; Rec."Withholding Tax Account")
                {
                    ApplicationArea = All;
                }
                field("WithHolding Tax"; Rec."WithHolding Tax")
                {
                    ApplicationArea = All;
                }
                field("Allow Over Draft"; Rec."Allow Over Draft")
                {
                    ApplicationArea = All;
                }
                field("Credit Limit(Overdraft)"; Rec."Credit Limit(Overdraft)")
                {
                    ApplicationArea = All;
                }
                field("Automatic Overdraft"; Rec."Automatic Overdraft")
                {
                    ApplicationArea = All;
                }
                field("Over Draft Interest %"; Rec."Over Draft Interest %")
                {
                    ApplicationArea = All;
                }
                field("Over Draft Interest Account"; Rec."Over Draft Interest Account")
                {
                    ApplicationArea = All;
                }
                field("Allow Multiple Over Draft"; Rec."Allow Multiple Over Draft")
                {
                    ApplicationArea = All;
                }
            }
            group("Credit Product")
            {
                Editable = DocumentEdit;
                Visible = CreditProductVisible;
                field("Maximum Guarantors"; Rec."Maximum Guarantors")
                {
                    ApplicationArea = All;
                }
                field("Minimum Guarantors"; Rec."Minimum Guarantors")
                {
                    ApplicationArea = All;
                }
                field("Interest Calculation Method"; Rec."Interest Calculation Method")
                {
                    ApplicationArea = All;
                }
                field("Min. Re-application Period"; Rec."Min. Re-application Period")
                {
                    ApplicationArea = All;
                }
                field("Minimum Loan Amount"; Rec."Minimum Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Maximum Loan Amount"; Rec."Maximum Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Prefferential Default installm"; Rec."Prefferential Default installm")
                {
                    ApplicationArea = All;
                }
                field("Ordinary Default Intallments"; Rec."Ordinary Default Intallments")
                {
                    ApplicationArea = All;
                }
                field("Repay Mode"; Rec."Repay Mode")
                {
                    ApplicationArea = All;
                }
                field("Use Cycle"; Rec."Use Cycle")
                {
                    ApplicationArea = All;
                }
                field("Grace Period - Interest"; Rec."Grace Period - Interest")
                {
                    ApplicationArea = All;
                }
                field("Grace Period - Principle"; Rec."Grace Period - Principle")
                {
                    ApplicationArea = All;
                }
                field("Installment Repayment Interval"; Rec."Installment Repayment Interval")
                {
                    ApplicationArea = All;
                }
                field("Compute Interest Due on Postin"; Rec."Compute Interest Due on Postin")
                {
                    ApplicationArea = All;
                }
                field("Fixed Loan Term"; Rec."Fixed Loan Term")
                {
                    ApplicationArea = All;
                }
                field("Ordinary Share Multiplier"; Rec."Ordinary Share Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Preferential Share Multiplier"; Rec."Preferential Share Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Repayment Frequency"; Rec."Repayment Frequency")
                {
                    ApplicationArea = All;
                }
                field("Loan Span"; Rec."Loan Span")
                {
                    ApplicationArea = All;
                }
                field("Recovery Priority"; Rec."Recovery Priority")
                {
                    ApplicationArea = All;
                }
                field("Search Code"; Rec."Search Code")
                {
                    ApplicationArea = All;
                }
                field("Nature of Loan Type"; Rec."Nature of Loan Type")
                {
                    ApplicationArea = All;
                }
                field("Type of Discounting"; Rec."Type of Discounting")
                {
                    ApplicationArea = All;
                }
                field("Discounting %"; Rec."Discounting %")
                {
                    ApplicationArea = All;
                }
                field("Computation %"; Rec."Computation %")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control81; Notes)
            {
            }
            systempart(Control82; MyNotes)
            {
            }
            systempart(Control83; Links)
            {
            }
        }
    }

    actions
    {
        area(creation)
        {
            group(ActionGroup96)
            {
                action("Product Charges")
                {
                    ApplicationArea = All;
                    Image = SetupPayment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Loan Product Charge Appl.";
                    RunPageLink = "Document No." = field("No.");
                }
                action("Appraisal Parameters")
                {
                    ApplicationArea = All;
                    Image = Evaluate;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "DCS Parameter Matrix Appl.";
                    RunPageLink = "Document No." = field("No.");
                }
                action("Related Product")
                {
                    ApplicationArea = All;
                    Image = Relatives;
                    Promoted = true;
                    RunObject = Page "Related Product Appl. List";
                    RunPageLink = "Document No." = field("No.");
                }
            }
        }
        area(navigation)
        {
            action("Product Application Document")
            {
                ApplicationArea = All;
                Image = Documents;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Product Application Document";
                RunPageLink = "Document No." = field("No.");
            }
        }
        area(processing)
        {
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
                        JuniorError: label 'You must specify either %1 %2 for %3';
                        IDJunior: Code[20];
                        ProductDocuments: Record "Product Application Documents";
                        RelatedProduct: Record "Related Product Application";
                        DCSParameter: Record "DCS Parameter Matrix Appl.";
                        DCSMatrixTxt: label 'Ensure Appraisal parameters are defines for this product.';
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open);

                        Rec.TestField(Rec."Product ID");
                        Rec.TestField(Rec."Product Description");
                        Rec.TestField(Rec."Account No. Prefix");
                        Rec.TestField(Rec."Product Posting Group");

                        case Rec."Product Class Type" of
                            Rec."product class type"::Savings:
                                begin
                                    Rec.TestField(Rec."Interest Rate (Min.)");
                                end;

                            Rec."product class type"::Loan:
                                begin
                                    Rec.TestField(Rec."Interest Rate (Min.)");
                                    Rec.TestField(Rec."Loan  Account [G/L]");
                                    Rec.TestField(Rec."Loan Interest Account [G/L]");
                                    Rec.TestField(Rec."Loan Receivable Account[G/L]");
                                    Rec.TestField(Rec."Bill Account");

                                    DCSParameter.Reset;
                                    DCSParameter.SetRange(DCSParameter."Document No.", Rec."No.");
                                    if not DCSParameter.FindFirst then begin
                                        Error(DCSMatrixTxt);
                                    end;
                                    /*TESTFIELD(); TESTFIELD(); TESTFIELD(); TESTFIELD(); TESTFIELD(); TESTFIELD();*/
                                end;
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
        SetControlAppearance;

        DocumentControl;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        FinancialsVisible: Boolean;
        SavingsProductVisible: Boolean;
        CreditProductVisible: Boolean;
        DocumentEdit: Boolean;
        InterestEdit: Boolean;


    procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;


    procedure DocumentControl()
    begin
        FinancialsVisible := true;

        if Rec."Product Class Type" = Rec."product class type"::" " then begin
            FinancialsVisible := false;
            SavingsProductVisible := false;
            CreditProductVisible := false;
        end;

        if Rec."Product Class Type" = Rec."product class type"::Loan then begin
            InterestEdit := true;
            CreditProductVisible := true;
        end else begin
            InterestEdit := false;
            CreditProductVisible := false;
        end;

        if Rec."Product Class Type" = Rec."product class type"::Savings then
            SavingsProductVisible := true
        else
            SavingsProductVisible := false;

        case Rec.Status of
            Rec.Status::Open:
                begin
                    DocumentEdit := true;
                end;
            Rec.Status::Pending, Rec.Status::Approved, Rec.Status::Rejected, Rec.Status::Converted:
                begin
                    DocumentEdit := false;
                end;
        end;
    end;
}

