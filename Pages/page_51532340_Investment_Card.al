#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532340 "Investment Card"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Investment Header";
    SourceTableView = where("Asset Type" = const("Money Market"));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Investment No"; Rec."Investment No")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Investment Type Code"; Rec."Investment Type Code")
                {
                    ApplicationArea = All;
                    Editable = InvTcode;
                }
                field("Investment Type Description"; Rec."Investment Type Description")
                {
                    ApplicationArea = All;
                }
                field(Institution; Rec.Institution)
                {
                    ApplicationArea = All;
                    Editable = Inst;
                }
                field("Institution Name"; Rec."Institution Name")
                {
                    ApplicationArea = All;
                }
                field("Vendor Credit Limit(LCY)"; Rec."Vendor Credit Limit(LCY)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Available Amount"; Rec."Available Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Deposit Type"; Rec."Deposit Type")
                {
                    ApplicationArea = All;
                    Editable = DepType;
                }
                field("Interest Mode"; Rec."Interest Mode")
                {
                    ApplicationArea = All;
                    Editable = IntMode;

                    trigger OnValidate()
                    begin
                        /*IF Status=Status::FulFilled THEN
                        FullFill:=TRUE
                        ELSE
                        IF Status=Status::Approved THEN
                        Approved:=TRUE
                        ELSE
                        FullFill:=TRUE;
                        IF "Interest Mode"="Interest Mode"::Advance THEN
                        WhtVissible:=FALSE
                        ELSE
                        WhtVissible:=TRUE;
                        */

                    end;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Editable = CurrCode;

                    trigger OnValidate()
                    begin
                        /*IF "Currency Code"<>'NGN' THEN
                        Forex:=TRUE;
                        */

                    end;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = RespCenter;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = Rmks;
                }
                group(Control25)
                {
                }
                field("Withholding Tax Code"; Rec."Withholding Tax Code")
                {
                    ApplicationArea = All;
                    Editable = WtaxCode;
                }
                field("Investment Date"; Rec."Investment Date")
                {
                    ApplicationArea = All;
                    Caption = 'Proposed Value Date';
                    Editable = INVdate;
                }
                field("Period Type"; Rec."Period Type")
                {
                    ApplicationArea = All;
                    Editable = pType;
                }
                field("Frequency Period"; Rec."Frequency Period")
                {
                    ApplicationArea = All;
                    Editable = Freq;
                }
                field(Tenor; Rec.Tenor)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Maturity Date"; Rec."Maturity Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Expected Payment Date"; Rec."Expected Payment Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    ApplicationArea = All;
                    Editable = Intrate;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Posted"; Rec."Date Posted")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Time Posted"; Rec."Time Posted")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Posted By"; Rec."Posted By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control4; "Money Market Subform")
            {
                Editable = Mmarketpage;
                SubPageLink = "Investment No" = field("Investment No");
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("Print Requisition")
            {
                ApplicationArea = All;
                Caption = 'Print Requisition';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                Visible = false;

                trigger OnAction()
                begin
                    /*PV.RESET;
                    PV.SETRANGE(PV."Requisition No.","Request No.");
                    IF PV.FIND('-') THEN
                    REPORT.RUN(39005736,TRUE,TRUE,PV);
                    */

                end;
            }
        }
        area(processing)
        {
            action("Check Compliance")
            {
                ApplicationArea = All;
                Image = CalculateHierarchy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    //ComplianceChecking()
                end;
            }
            action("Place Deal")
            {
                ApplicationArea = All;
                Image = Purchase;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if (Rec.Status = Rec.Status::Approved) or (Rec.Status = Rec.Status::Fulfilled) then begin

                        PaymentsHeader.Reset;//39005566
                        PaymentsHeader.SetRange(PaymentsHeader."Creation Doc Type", PaymentsHeader."creation doc type"::Investment);
                        PaymentsHeader.SetRange(PaymentsHeader."Creation Doc No.", Rec."Investment No");
                        if PaymentsHeader.Find('-') then begin

                            if PaymentsHeader.Posted = false then
                                Page.Run(39005500, PaymentsHeader)
                            else
                                Page.Run(39005566, PaymentsHeader);
                        end else begin
                            Rec.CreatePaymentDoc;
                        end;
                    end else
                        Error(DocMustbeApprovedorFulfilled);
                end;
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


                        Rec.TestField(Rec."Investment Type Code");
                        Rec.TestField(Rec.Institution);
                        Rec.TestField(Rec."Responsibility Center");
                        Rec.TestField(Rec."Withholding Tax Code");
                        Rec.TestField(Rec."Investment Date");
                        Rec.TestField(Rec."Frequency Period");
                        Rec.TestField(Rec."Interest Rate");

                        if Rec.Status <> Rec.Status::Open then
                            Error(DocMustbeOpen);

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

                        if Rec.Status <> Rec.Status::"Pending Approval" then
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

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
        UpdateControls;
    end;

    trigger OnInit()
    begin
        UpdateControls;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Asset Type" := Rec."asset type"::"Money Market";
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Asset Type" := Rec."asset type"::"Money Market";
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        InvTcode: Boolean;
        Inst: Boolean;
        DepType: Boolean;
        IntMode: Boolean;
        CurrCode: Boolean;
        RespCenter: Boolean;
        Rmks: Boolean;
        WtaxCode: Boolean;
        INVdate: Boolean;
        pType: Boolean;
        Freq: Boolean;
        Intrate: Boolean;
        Mmarketpage: Boolean;
        DocMustbeApprovedorFulfilled: label 'This application request must be approved';
        PaymentsHeader: Record "Payments Header";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;

    local procedure UpdateControls()
    begin

        if Rec.Status = Rec.Status::Open then begin
            InvTcode := true;
            Inst := true;
            DepType := false;
            IntMode := false;
            CurrCode := true;
            RespCenter := true;
            Rmks := true;
            WtaxCode := true;
            INVdate := true;
            pType := true;
            Freq := true;
            Intrate := true;
            Mmarketpage := true;
        end;


        if Rec.Status = Rec.Status::"Pending Approval" then begin
            InvTcode := false;
            Inst := false;
            DepType := false;
            IntMode := false;
            CurrCode := false;
            RespCenter := false;
            Rmks := false;
            WtaxCode := false;
            INVdate := false;
            pType := false;
            Freq := false;
            Intrate := false;
            Mmarketpage := false;
        end;


        if Rec.Status = Rec.Status::Rejected then begin
            InvTcode := false;
            Inst := false;
            DepType := false;
            IntMode := false;
            CurrCode := false;
            RespCenter := false;
            Rmks := false;
            WtaxCode := false;
            INVdate := false;
            pType := false;
            Freq := false;
            Intrate := false;
            Mmarketpage := false;
        end;

        if Rec.Status = Rec.Status::Approved then begin
            InvTcode := false;
            Inst := false;
            DepType := false;
            IntMode := false;
            CurrCode := false;
            RespCenter := false;
            Rmks := false;
            WtaxCode := false;
            INVdate := false;
            pType := false;
            Freq := false;
            Intrate := false;
            Mmarketpage := false;
        end;

        if Rec.Status = Rec.Status::Fulfilled then begin
            InvTcode := false;
            Inst := false;
            DepType := false;
            IntMode := false;
            CurrCode := false;
            RespCenter := false;
            Rmks := false;
            WtaxCode := false;
            INVdate := false;
            pType := false;
            Freq := false;
            Intrate := false;
            Mmarketpage := false;
        end;
    end;
}

