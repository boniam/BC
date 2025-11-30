#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532258 "Loan Application Card"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Loan File,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = Loans;
    SourceTableView = where(Posted = const(false));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Loan Group"; Rec."Loan Group")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("CRM Application No."; Rec."CRM Application No.")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                    Visible = false;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                    Caption = 'Member No';
                    Editable = ApplicationDetailsEdit;
                    ShowMandatory = true;
                }
                field("Staff No"; Rec."Staff No")
                {
                    ApplicationArea = All;
                    Caption = 'Farm/Staff No.';
                    Editable = false;
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;

                    trigger OnValidate()
                    begin
                        Rec.TestField(Rec.Posted, false);
                    end;
                }
                field("Loan Product Type"; Rec."Loan Product Type")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                    ShowMandatory = true;
                }
                field("Loan Product Type Name"; Rec."Loan Product Type Name")
                {
                    ApplicationArea = All;
                }
                field("Loan Process Type"; Rec."Loan Process Type")
                {
                    ApplicationArea = All;
                    Caption = 'Loan Process Type';
                }
                field("Interest Calculation Method"; Rec."Interest Calculation Method")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Share Boosted Amount"; Rec."Share Boosted Amount")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Parameter Type"; Rec."Appraisal Parameter Type")
                {
                    ApplicationArea = All;
                }
                field("Member Deposits"; Rec."Member Deposits")
                {
                    ApplicationArea = All;
                }
                field(Installments; Rec.Installments)
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field("Charge Upfront Interest"; Rec."Charge Upfront Interest")
                {
                    ApplicationArea = All;
                }
                field(Interest; Rec.Interest)
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field("Requested Amount"; Rec."Requested Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Amount Applied';
                    Editable = ApplicationDetailsEdit;

                    trigger OnValidate()
                    begin
                        Rec.TestField(Rec.Posted, false);

                        if Rec."Amount To Disburse" <> Rec."Approved Amount" then
                            PartialDisbV := true else
                            PartialDisbV := false;
                    end;
                }
                field("Recommended Amount"; Rec."Recommended Amount")
                {
                    ApplicationArea = All;
                    Caption = 'System Recommended Amount';
                    Editable = false;
                }
                field("Approved Amount"; Rec."Approved Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Approved Amount';
                    Editable = ApplicationDetailsEdit;

                    trigger OnValidate()
                    begin
                        if Rec."Amount To Disburse" <> Rec."Approved Amount" then
                            PartialDisbV := true else
                            PartialDisbV := false;
                    end;
                }
                field("Amount To Disburse"; Rec."Amount To Disburse")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;

                    trigger OnValidate()
                    begin
                        Rec.Validate(Rec."Mode of Disbursement");
                        //IF "Mode of Disbursement"="Mode of Disbursement"::"Partial Disbursement" THEN
                        if Rec."Amount To Disburse" <> Rec."Approved Amount" then
                            PartialDisbV := true else
                            PartialDisbV := false;
                    end;
                }
                field("Comment for Exemptions"; Rec."Comment for Exemptions")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = true;
                    Visible = true;
                }
                field("CRB Rating"; Rec."CRB Rating")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field(Source; Rec.Source)
                {
                    ApplicationArea = All;
                }
                field("SASRA Main Sector"; Rec."SASRA Main Sector")
                {
                    ApplicationArea = All;
                }
                field("SASRA Sub Sector I"; Rec."SASRA Sub Sector I")
                {
                    ApplicationArea = All;
                }
                field("SASRA Sub Sector II"; Rec."SASRA Sub Sector II")
                {
                    ApplicationArea = All;
                }
                field("Purpose of Loan"; Rec."Purpose of Loan")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field("Share Capital Loan"; Rec."Share Capital Loan")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("BDE Type"; Rec."BDE Type")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                    Visible = false;
                }
                field("Loan BDE"; Rec."Loan BDE")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                    Visible = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field("Village/Estate"; Rec."Village/Estate")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Loan Appraised By"; Rec."Loan Appraised By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Loans - Deposit Purchase"; Rec."Loans - Deposit Purchase")
                {
                    ApplicationArea = All;
                    Caption = 'Share Boosting- Purchase';
                    Editable = ApplicationDetailsEdit;
                }
                field("Boost Deposits"; Rec."Boost Deposits")
                {
                    ApplicationArea = All;
                }
                field("Boost Share Capital"; Rec."Boost Share Capital")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Centre"; Rec."Responsibility Centre")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field("Self Guarantee"; Rec."Self Guarantee")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field("Loan Account"; Rec."Loan Account")
                {
                    ApplicationArea = All;
                }
                field("Disbursement Account No"; Rec."Disbursement Account No")
                {
                    ApplicationArea = All;
                }
                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    Editable = ApprovedEdit;
                }
                field(Repayment; Rec.Repayment)
                {
                    ApplicationArea = All;
                }
                field("Discounted Amount"; Rec."Discounted Amount")
                {
                    ApplicationArea = All;
                    Editable = ApprovedEdit;
                }
                field("Mode of Disbursement"; Rec."Mode of Disbursement")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                group(".")
                {
                    Visible = PartialDisbV;
                    field("Partial Disbursement Amount"; Rec."Partial Disbursement Amount")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
                field("Disbursement Destination"; Rec."Disbursement Destination")
                {
                    ApplicationArea = All;
                    Editable = ApplicationDetailsEdit;
                }
                field("Captured By"; Rec."Captured By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Referred By"; Rec."Referred By")
                {
                    ApplicationArea = All;
                }
                field("Sales Person"; Rec."Sales Person")
                {
                    ApplicationArea = All;
                }
                field("Repayment Frequency"; Rec."Repayment Frequency")
                {
                    ApplicationArea = All;
                }
                field("Disbursement Date"; Rec."Disbursement Date")
                {
                    ApplicationArea = All;
                }
                field("Repayment Start Date"; Rec."Repayment Start Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = true;
                }
                field("Expected Date of Completion"; Rec."Expected Date of Completion")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = true;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Loan Rejection Reason"; Rec."Loan Rejection Reason")
                {
                    ApplicationArea = All;
                    Editable = DisbursementEdit;
                }
                field("Loan Category"; Rec."Loan Category")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Loan Payment Schedule")
            {
                ApplicationArea = All;
                Image = ReturnCustomerBill;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Page "Loan Payment Schedule";
                RunPageLink = "Loan No." = field("Loan No.");
            }
            separator(Action18)
            {
            }
            action("Create Loan Account")
            {
                ApplicationArea = All;
                Image = NewCustomer;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec."Loan Account" := LoanProcess."CreateLoan Account"(Rec."Member No.", Rec."Loan Product Type");
                    Rec.Modify;
                end;
            }
            separator(Action89)
            {
            }
            action("Update Loan Account")
            {
                ApplicationArea = All;
                Image = update;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ProdFac: Record "Product Factory";
                    AcctNo: Code[20];
                begin
                    if ProdFac.Get(Rec."Loan Product Type") then begin
                        if (ProdFac."Nature of Loan Type" = ProdFac."nature of loan type"::Normal) or (ProdFac."Nature of Loan Type" = ProdFac."nature of loan type"::" ") then begin
                            if Confirm('Are you sure you want to create Loan Account', true) = false then
                                exit;
                        end;


                        AcctNo := ProdFac."Account No. Prefix" + Rec."Member No." + ProdFac."Account No. Suffix";
                        Rec."Loan Account" := AcctNo;
                    end;
                end;
            }
            separator(Action44)
            {
            }
            action("Partial Loan Disbursement Schedule")
            {
                ApplicationArea = All;
                Caption = 'Partial Loan Disbursement Schedule';
                Image = PutAwayWorksheet;
                Promoted = true;
                PromotedCategory = Category8;
                PromotedIsBig = true;
                RunObject = Page "Partial Disbursement Schedule";
                RunPageLink = "Loan No." = field("Loan No.");
                Visible = PartialDisbV;
            }
            separator(Action21)
            {
            }
            action("Guarantors & Security")
            {
                ApplicationArea = All;
                Caption = 'Guarantors& Security';
                Image = ItemGroup;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
                RunObject = Page "Loan Guarantors and Security";
                RunPageLink = "Loan No" = field("Loan No.");
            }
            separator(Action24)
            {
            }
            action("Loan Top Ups")
            {
                ApplicationArea = All;
                Image = Add;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
                RunObject = Page "Loan Top Up";
                RunPageLink = "Loan No." = field("Loan No."),
                              "Client Code" = field("Member No.");
            }
            separator(Action56)
            {
            }
            action("Recovery Modes")
            {
                ApplicationArea = All;
                Image = ReceivableBill;
                Promoted = true;
                RunObject = Page "Loan Recovery Modes";
                RunPageLink = "Loan No." = field("Loan No.");
            }
            action("Repayment Method")
            {
                ApplicationArea = All;
                Image = Payment;
                Promoted = true;
                PromotedCategory = Category9;
                PromotedIsBig = true;
                RunObject = Page "Loan Payment Method";
                RunPageLink = "Loan No." = field("Loan No."),
                              "Member No." = field("Member No.");

                trigger OnAction()
                begin

                    if Rec."Appraisal Parameter Type" = Rec."appraisal parameter type"::"Long Term" then begin
                        RepMethods.Reset;
                        RepMethods.SetRange("Loan No.", Rec."Loan No.");
                        if not RepMethods.Find('-') then begin
                            RepMethods."Loan No." := Rec."Loan No.";
                            RepMethods.Amount := Rec.Repayment;
                            RepMethods."Member No." := Rec."Member No.";
                            RepMethods."Payment Method" := RepMethods."payment method"::Checkoff;
                            RepMethods.Insert;
                        end;
                    end;
                end;
            }
            action("Send SMS")
            {
                ApplicationArea = All;
                Image = SendMail;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to send sms notification to the member?') then
                        exit;
                    SMSMessages.Reset;
                    SMSMessages.SetRange(SMSMessages.Source, SMSMessages.Source::"Loan Application");
                    SMSMessages.SetRange(SMSMessages."Document No", Rec."Loan No.");
                    SMSMessages.SetRange(SMSMessages."Account No", Rec."Member No.");
                    if SMSMessages.Find('-') then begin
                        if not Confirm('SMS to this member for product' + ' ' + Rec."Loan Product Type Name" + ' ' + 'and amount' + ' ' + Format(Rec."Approved Amount") + ' ' + 'has already been sent,Do you wish to resend?') then
                            exit;
                    end;
                    CompInfo.Get();
                    Members.Get(Rec."Member No.");
                    SendSMS.SendSms(Sourcetype::"Loan Application", Members."Mobile Phone No", 'Dear' + ' ' + Rec."Member Name" + ' ' + 'We have received your loan application of: ' + Rec."Loan Product Type Name" + 'amounting KSH ' + Format(Rec."Approved Amount") +
                     '. If in dispute call' + ' ' + CompInfo."Phone No.", Rec."Loan No.", Rec."Member No.", false);
                    Message('SMS Sent');
                end;
            }
            separator(Action25)
            {
            }
            action("Other Commitments Clearance")
            {
                ApplicationArea = All;
                Caption = 'External Payments';
                Image = Cost;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
                RunObject = Page "Other Commitments Clearance";
                RunPageLink = "Loan No." = field("Loan No.");
            }
            separator(Action27)
            {
            }
            action("Loan Application Form")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    LoanApp.Reset;
                    LoanApp.SetRange(LoanApp."Loan No.", Rec."Loan No.");
                    if LoanApp.Find('-') then Report.Run(52018510, true, false, LoanApp)
                end;
            }
            separator(Action90)
            {
            }
            action("Loan Application Form-Farmer")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    LoanApp.Reset;
                    LoanApp.SetRange(LoanApp."Loan No.", Rec."Loan No.");
                    if LoanApp.Find('-') then Report.Run(52018512, true, false, LoanApp)
                end;
            }
            separator(Action95)
            {
            }
            action("Loan Application Form-Asset")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    LoanApp.Reset;
                    LoanApp.SetRange(LoanApp."Loan No.", Rec."Loan No.");
                    if LoanApp.Find('-') then Report.Run(52018513, true, false, LoanApp)
                end;
            }
            separator(Action92)
            {
            }
            action("Appraisal Parameters")
            {
                ApplicationArea = All;
                Image = StatisticsGroup;
                Promoted = true;
                PromotedCategory = Category9;
                PromotedIsBig = true;
                RunObject = Page "Appraisal Salary Details";
                RunPageLink = "Loan No" = field("Loan No."),
                              "Client Code" = field("Member No.");

                trigger OnAction()
                begin


                    //Load defaults
                    AppraisalDetailsSetup.Reset;
                    AppraisalDetailsSetup.SetRange(AppraisalDetailsSetup."Product ID", Rec."Loan Product Type");    //commented on was bringing error(Ojay)
                    if AppraisalDetailsSetup.Find('-') then begin
                        repeat
                            AppraisalSalDetails.Reset;
                            AppraisalSalDetails.SetRange(AppraisalSalDetails."Loan No", Rec."Loan No.");
                            AppraisalSalDetails.SetRange(AppraisalSalDetails.Type, AppraisalDetailsSetup.Type);
                            AppraisalSalDetails.SetRange(Code, AppraisalDetailsSetup.Code);
                            if AppraisalSalDetails.Find('-') then
                                exit;
                            PRPeriodTransactions.Reset;
                            PRPeriodTransactions.SetCurrentkey("Payroll Period");
                            PRPeriodTransactions.SetRange("Employee Code", Rec."Staff No");
                            if PRPeriodTransactions.Find('+') then begin
                                if AppraisalDetailsSetup.Type = AppraisalDetailsSetup.Type::Basic then begin
                                    PRPeriodTrans.Reset;
                                    PRPeriodTrans.SetCurrentkey("Payroll Period");
                                    PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", Rec."Staff No"/*PRPeriodTransactions."Employee Code"*/);
                                    //PRPeriodTrans.SETRANGE("Payroll Period",PRPeriodTransactions."Payroll Period");
                                    PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Name", 'Basic Pay');
                                    if PRPeriodTrans.Find('-') then begin
                                        // MESSAGE('Period %1, Amount %2',PRPeriodTrans."Payroll Period",PRPeriodTrans.Amount);
                                        //weka basic pay entries here
                                        AppraisalSalDetails.Init;
                                        AppraisalSalDetails."Loan No" := Rec."Loan No.";
                                        AppraisalSalDetails."Client Code" := Rec."Member No.";
                                        AppraisalSalDetails.Code := AppraisalDetailsSetup.Code;
                                        AppraisalSalDetails.Description := AppraisalDetailsSetup.Description;
                                        AppraisalSalDetails.Type := AppraisalDetailsSetup.Type;
                                        AppraisalSalDetails."Amount Calculation Method" := AppraisalDetailsSetup."Amount Calculation Method";
                                        AppraisalSalDetails."Rate Per unit" := AppraisalDetailsSetup."Rate Per unit";
                                        AppraisalSalDetails."Multiplier Qualification" := AppraisalDetailsSetup."Multiplier Qualification";
                                        AppraisalSalDetails.Amount := PRPeriodTrans.Amount;
                                        AppraisalSalDetails.Insert;
                                    end;
                                end else begin
                                    //Not Basic
                                    if (AppraisalDetailsSetup.Type = AppraisalDetailsSetup.Type::Earnings) or (AppraisalDetailsSetup.Type = AppraisalDetailsSetup.Type::"Gross Pay") then begin
                                        //IF PRPeriodTransactions."Transaction Type"=PRPeriodTransactions."Transaction Type"::Income THEN
                                        PRPeriodTrans.Reset;
                                        PRPeriodTrans.SetCurrentkey("Payroll Period");
                                        PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", PRPeriodTransactions."Employee Code");
                                        //PRPeriodTrans.SETRANGE("Payroll Period",PRPeriodTransactions."Payroll Period");
                                        PRPeriodTrans.SetFilter(PRPeriodTrans."Transaction Name", '<> %1', 'Basic Pay');
                                        PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Type", PRPeriodTrans."transaction type"::Income);
                                        if PRPeriodTrans.Find('-') then begin
                                            //ingiza income hapa
                                            AppraisalSalDetails.Init;
                                            AppraisalSalDetails."Loan No" := Rec."Loan No.";
                                            AppraisalSalDetails."Client Code" := Rec."Member No.";
                                            AppraisalSalDetails.Code := AppraisalDetailsSetup.Code;
                                            AppraisalSalDetails.Description := AppraisalDetailsSetup.Description;
                                            AppraisalSalDetails.Type := AppraisalDetailsSetup.Type;
                                            AppraisalSalDetails."Amount Calculation Method" := AppraisalDetailsSetup."Amount Calculation Method";
                                            AppraisalSalDetails."Rate Per unit" := AppraisalDetailsSetup."Rate Per unit";
                                            AppraisalSalDetails."Multiplier Qualification" := AppraisalDetailsSetup."Multiplier Qualification";
                                            AppraisalSalDetails.Amount := PRPeriodTrans.Amount;
                                            AppraisalSalDetails.Insert;
                                        end;
                                    end else begin
                                        PRPeriodTrans.Reset;
                                        PRPeriodTrans.SetCurrentkey("Payroll Period");
                                        PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", PRPeriodTransactions."Employee Code");
                                        // PRPeriodTrans.SETRANGE("Payroll Period",PRPeriodTransactions."Payroll Period");
                                        PRPeriodTrans.SetFilter(PRPeriodTrans."Transaction Name", '<> %1', 'Basic Pay');
                                        PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Type", PRPeriodTrans."transaction type"::Deduction);
                                        if PRPeriodTrans.Find('-') then begin
                                            //ingiza deductions hapa
                                            AppraisalSalDetails.Init;
                                            AppraisalSalDetails."Loan No" := Rec."Loan No.";
                                            AppraisalSalDetails."Client Code" := Rec."Member No.";
                                            AppraisalSalDetails.Code := AppraisalDetailsSetup.Code;
                                            AppraisalSalDetails.Description := AppraisalDetailsSetup.Description;
                                            AppraisalSalDetails.Type := AppraisalDetailsSetup.Type;
                                            AppraisalSalDetails."Amount Calculation Method" := AppraisalDetailsSetup."Amount Calculation Method";
                                            AppraisalSalDetails."Rate Per unit" := AppraisalDetailsSetup."Rate Per unit";
                                            AppraisalSalDetails."Multiplier Qualification" := AppraisalDetailsSetup."Multiplier Qualification";
                                            AppraisalSalDetails.Amount := PRPeriodTrans.Amount;
                                            AppraisalSalDetails.Insert;
                                        end;
                                    end;
                                end;
                            end else begin

                                AppraisalSalDetails.Init;
                                AppraisalSalDetails."Loan No" := Rec."Loan No.";
                                AppraisalSalDetails."Client Code" := Rec."Member No.";
                                AppraisalSalDetails.Code := AppraisalDetailsSetup.Code;
                                AppraisalSalDetails.Description := AppraisalDetailsSetup.Description;
                                AppraisalSalDetails.Type := AppraisalDetailsSetup.Type;
                                AppraisalSalDetails."Amount Calculation Method" := AppraisalDetailsSetup."Amount Calculation Method";
                                AppraisalSalDetails."Rate Per unit" := AppraisalDetailsSetup."Rate Per unit";
                                AppraisalSalDetails."Multiplier Qualification" := AppraisalDetailsSetup."Multiplier Qualification";
                                AppraisalSalDetails.Amount := PRPeriodTrans.Amount;
                                AppraisalSalDetails.Insert;
                            end;
                        until AppraisalDetailsSetup.Next = 0;
                    end;

                end;
            }
            separator(Action33)
            {
            }
            action("Generate Repayment  Schedule")
            {
                ApplicationArea = All;
                Image = ReceivableBill;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if Rec.Posted then
                        Error('The loan is already posted thus cannot generate the schedule');

                    //Delete schedule
                    RSchedule.Reset;
                    RSchedule.SetRange(RSchedule."Loan No.", Rec."Loan No.");
                    RSchedule.DeleteAll;

                    QCounter := 0;
                    QCounter := 3;
                    FactoredInstallments := 0;

                    LoansR.Reset;
                    LoansR.SetRange(LoansR."Loan No.", Rec."Loan No.");
                    if LoansR.Find('-') then begin

                        Rec.TestField(Rec."Disbursement Date");
                        Rec.TestField(Rec."Repayment Start Date");


                        LoanAmount := LoansR."Approved Amount";
                        InterestRate := LoansR.Interest;
                        RepayPeriod := LoansR.Installments;
                        InitialInstal := LoansR.Installments;
                        LBalance := LoansR."Approved Amount";
                        RunDate := Rec."Repayment Start Date";

                        case LoansR.GetRepaymentFrequency(LoansR."Loan No.") of
                            'Daily':
                                FactoredInstallments := ROUND(LoansR.Installments * 30, 1, '>');

                            'Weekly':
                                FactoredInstallments := ROUND(LoansR.Installments * 4, 1, '>');

                            'Quarterly':
                                FactoredInstallments := ROUND(LoansR.Installments / 4, 1, '>');

                            'Bi-Annual':
                                FactoredInstallments := ROUND(LoansR.Installments / 6, 1, '>');

                            'Yearly':
                                begin
                                    FactoredInstallments := ROUND(LoansR.Installments / 12, 1, '>');
                                    RunDate := CalcDate('1Y', RunDate);
                                end;
                        end;

                        RepayPeriod := FactoredInstallments;
                        InitialInstal := FactoredInstallments;

                        InstalNo := 0;

                        //Repayment Frequency
                        repeat
                            InstalNo := InstalNo + 1;

                            //kma
                            if Rec."Interest Calculation Method" = Rec."interest calculation method"::Amortised then begin
                                //TESTFIELD(Interest);
                                Rec.TestField(Rec.Installments);
                                if Rec.Interest <> 0 then begin
                                    TotalMRepay := ROUND((InterestRate / 12 / 100) / (1 - Power((1 + (InterestRate / 12 / 100)), -(RepayPeriod))) * (LoanAmount), 0.0001, '>');
                                    LInterest := ROUND(LBalance / 100 / 12 * InterestRate, 0.0001, '>');
                                    LPrincipal := TotalMRepay - LInterest;
                                end else begin
                                    TotalMRepay := LoanAmount / Rec.Installments;//ROUND((InterestRate/12/100) / (1 - POWER((1 +(InterestRate/12/100)),- (RepayPeriod))) * (LoanAmount),0.0001,'>');
                                    LInterest := 0;//ROUND(LBalance / 100 / 12 * InterestRate,0.0001,'>');
                                    LPrincipal := TotalMRepay - LInterest;
                                end;
                            end;

                            if Rec."Interest Calculation Method" = Rec."interest calculation method"::"Straight Line" then begin
                                //TESTFIELD(Interest);
                                Rec.TestField(Rec.Installments);
                                LPrincipal := LoanAmount / RepayPeriod;
                                if Rec.Interest <> 0 then
                                    LInterest := (InterestRate / 12 / 100) * LoanAmount;
                                //Grace Period Interest
                                //LInterest:=(LInterest*InitialInstal)/(InitialInstal-InitialGraceInt);
                            end;

                            if (Rec."Interest Calculation Method" = Rec."interest calculation method"::"Reducing Balance") or
                              (Rec."Interest Calculation Method" = Rec."interest calculation method"::"Reducing Flat") then begin
                                //TESTFIELD(Interest);
                                Rec.TestField(Rec.Installments);
                                LPrincipal := LoanAmount / RepayPeriod;
                                if Rec.Interest <> 0 then
                                    LInterest := ROUND((InterestRate / 12 / 100) * LBalance, 1.0, '>');
                            end;
                            /*
                            IF "Interest Calculation Method"="Interest Calculation Method"::"Straight Line" THEN BEGIN
                            TESTFIELD(Repayment);
                            IF LBalance < Repayment THEN
                            LPrincipal:=LBalance
                            ELSE
                            LPrincipal:=Repayment;
                            LInterest:=Interest;
                            END;
                            */
                            //kma



                            //Grace Period
                            if GrPrinciple > 0 then begin
                                LPrincipal := 0
                            end else begin
                                //IF "Instalment Period" <> InPeriod THEN
                                LBalance := LBalance - LPrincipal;

                            end;

                            if GrInterest > 0 then
                                LInterest := 0;

                            GrPrinciple := GrPrinciple - 1;
                            GrInterest := GrInterest - 1;

                            Evaluate(RepayCode, Format(InstalNo));

                            RSchedule.Init;
                            RSchedule."Repayment Code" := RepayCode;
                            RSchedule."Loan No." := Rec."Loan No.";
                            RSchedule."Loan Amount" := LoanAmount;
                            RSchedule."Instalment No" := InstalNo;
                            RSchedule."Repayment Date" := RunDate;
                            RSchedule."Member No." := Rec."Member No.";
                            RSchedule."Loan Category" := Rec."Loan Product Type";
                            RSchedule."Monthly Repayment" := LInterest + LPrincipal;
                            RSchedule."Monthly Interest" := LInterest;
                            RSchedule."Principal Repayment" := LPrincipal;
                            RSchedule.Insert;


                            //Repayment Frequency
                            if Rec."Repayment Frequency" = Rec."repayment frequency"::Daily then
                                RunDate := CalcDate('1D', RunDate)
                            else if Rec."Repayment Frequency" = Rec."repayment frequency"::Weekly then
                                RunDate := CalcDate('1W', RunDate)
                            else if Rec."Repayment Frequency" = Rec."repayment frequency"::Monthly then
                                RunDate := CalcDate('1M', RunDate)
                            else if Rec."Repayment Frequency" = Rec."repayment frequency"::Quarterly then
                                RunDate := CalcDate('1Q', RunDate)
                            else if Rec."Repayment Frequency" = Rec."repayment frequency"::"Bi-Annual" then
                                RunDate := CalcDate('6M', RunDate)
                            else if Rec."Repayment Frequency" = Rec."repayment frequency"::Yearly then
                                RunDate := CalcDate('1Y', RunDate);

                        until LBalance < 1

                    end;

                    Commit;



                    LoanApp.Reset;
                    LoanApp.SetRange(LoanApp."Loan No.", Rec."Loan No.");
                    if LoanApp.Find('-') then
                        Report.Run(51532297, true, false, LoanApp);

                end;
            }
            separator(Action42)
            {
            }
            action("Mandatory Requirements")
            {
                ApplicationArea = All;
                Image = RegisteredDocs;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                RunObject = Page "Loan Required Documents";
                RunPageLink = "Loan No." = field("Loan No.");
            }
            separator(Action47)
            {
            }
            action("Member Card")
            {
                ApplicationArea = All;
                Image = CustomerCode;
                Promoted = true;
                PromotedCategory = Category8;
                PromotedIsBig = true;
                RunObject = Page "Member Single";
                RunPageLink = "No." = field("Member No.");
                RunPageMode = View;
            }
            separator(Action51)
            {
            }
            action("Loan History")
            {
                ApplicationArea = All;
                Image = History;
                Promoted = true;
                PromotedCategory = Category9;
                PromotedIsBig = true;
                RunObject = Page "Loan History";
                RunPageLink = "Loan Application No." = field("Loan No.");
            }
            separator(Action48)
            {
            }
            action("Business Income")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                RunObject = Page "Business Incomes";
                RunPageLink = "Loan No." = field("Loan No.");

                trigger OnAction()
                begin
                    LoanProcess.BusinessLoan(Rec);
                end;
            }
            separator(Action34)
            {
            }
            action("Loan Appraisal Report")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    LoanApp.Reset;
                    LoanApp.SetRange(LoanApp."Loan No.", Rec."Loan No.");
                    if LoanApp.Find('-') then begin
                        if LoanApp."Appraisal Parameter Type" = LoanApp."appraisal parameter type"::"Long Term" then
                            Report.Run(39004337, true, false, LoanApp)
                        else if LoanApp."Appraisal Parameter Type" = LoanApp."appraisal parameter type"::Advance then
                            Report.Run(39004266, true, false, LoanApp)

                    end;
                end;
            }
            separator(Action53)
            {
            }
            action("Post Advance")
            {
                ApplicationArea = All;
                Image = post;
                Promoted = true;
                PromotedCategory = Category8;
                PromotedIsBig = true;
                Visible = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to Post?') then
                        exit else begin
                        if ProdFac.Get(Rec."Loan Product Type") then begin
                            if ProdFac."Does not Require Batching" then
                                LoanProcess.PostSingleLoan(Rec."Loan No.")
                            else
                                Error('This product requires a batch process');
                        end;
                    end;
                end;
            }
            separator(Action37)
            {
            }
            action("Discount Loan")
            {
                ApplicationArea = All;
                Image = Discount;
                Promoted = true;
                PromotedCategory = Category8;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to discount loan?', false) = true then begin
                        LoanProcess.PostDiscounting(Rec."Loan No.", Rec."Discounted Amount");

                        //Reset
                        Rec."Discounted Amount" := 0;
                        Rec.Modify;
                    end;
                end;
            }
            separator(Action13)
            {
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

                    ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                end;
            }
            separator(Action28)
            {
            }
            action(SendApprovalRequest)
            {
                ApplicationArea = All;
                Caption = 'Send A&pproval Request';
                Enabled = not OpenApprovalEntriesExist;
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = New;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    Rec.TestField(Rec."Repayment Start Date");

                    if Rec."Loans - Deposit Purchase" <> 0 then begin
                        if Rec."Boost Deposits" = false then begin
                            Rec.TestField(Rec."Boost Share Capital")
                        end;
                        if Rec."Boost Deposits" = true and Rec."Boost Share Capital" = true then Error('You cannot choose both options at once');
                    end;

                    //Check minimum requirements
                    Rec.TestField(Rec."SASRA Main Sector");
                    Rec.TestField(Rec."SASRA Sub Sector I");
                    Rec.TestField(Rec."SASRA Sub Sector II");

                    ValidateReq;
                    TotalOffset := 0;

                    //salaried loans
                    //Get if salary based loan and the frequency in that period
                    ProdFac.Get(Rec."Loan Product Type");
                    PRPeriodTransactions.Reset;
                    PRPeriodTransactions.SetRange("Employee Code", Rec."Staff No");
                    if not PRPeriodTransactions.Find('-') then begin
                        if ProdFac."Repay Mode" = ProdFac."repay mode"::Salary then begin
                            EndDateSalo := CalcDate('-' + Format(ProdFac."Salary Period"), Today);//+FORMAT(ProdFac."No. of Salary Times")
                            SalProc.Reset;
                            SalProc.SetRange("Account No.", Rec."Disbursement Account No");
                            SalProc.SetRange("Posting Date", EndDateSalo, Today);
                            SalProc.SetRange(Posted, true);
                            if SalProc.Find('-') then begin
                                if SalProc.Count < ProdFac."No. of Salary Times" then
                                    Error(Text010);

                            end else
                                Error(Text010);
                        end;
                    end;
                    //Check if checkoff product and ensure salary details captured
                    //Check if company code expects salary
                    /*
                    IF Cust.GET(Members."Employer Code") THEN BEGIN
                      IF (Cust."Loan Qualification"=Cust."Loan Qualification"::"Basic Pay") OR (Cust."Loan Qualification"=Cust."Loan Qualification"::"Gross Pay") THEN
                        IF ("Appraisal Requires Deposits"="Appraisal Requires Deposits"::Yes) OR ("Appraisal Requires Deposits"="Appraisal Requires Deposits"::No) THEN BEGIN
                          AppraisalSalDetails.RESET;
                          AppraisalSalDetails.SETRANGE("Loan No","Loan No.");
                          IF NOT AppraisalSalDetails.FIND('-') THEN
                            ERROR(Text009);
                      END ELSE BEGIN
                        RepMethods.RESET;
                        RepMethods.SETRANGE("Loan No.","Loan No.");
                        IF RepMethods.FIND('-') THEN BEGIN
                          IF (RepMethods."Payment Method"<>RepMethods."Payment Method"::"Standing Order(External)") AND
                            (RepMethods."Payment Method"<>RepMethods."Payment Method"::"Standing Order(Internal)") THEN
                            ERROR(Text013);
                        END;
                      END ELSE
                      ERROR(Text012);
                    
                    END;
                    */
                    //Check costs
                    PartialSched.Reset;
                    PartialSched.SetRange(PartialSched."Loan No.", Rec."Loan No.");
                    if PartialSched.Find('-') then begin
                        PartialSched.CalcSums(PartialSched.Amount);
                        if Rec."Amount To Disburse" + PartialSched.Amount <> Rec."Approved Amount" then
                            Error(AmtErr);
                    end;
                    Rec.TestField(Rec."Loan Account");
                    Rec.TestField(Rec."Disbursement Account No");
                    Rec.TestField(Rec."Disbursement Date");
                    Rec.TestField(Rec."Loan Product Type");
                    Rec.TestField(Rec."Amount To Disburse");
                    Rec.TestField(Rec."Global Dimension 1 Code");
                    //TESTFIELD("Global Dimension 2 Code");
                    Rec.TestField(Rec."Approved Amount");
                    Rec.TestField(Rec."Disbursement Account No");

                    //Test Recovery Mode
                    Recovery.Reset;
                    Recovery.SetRange(Recovery."Loan No.", Rec."Loan No.");
                    if not Recovery.FindFirst then begin
                        Error('Please Include The Recovery Mode For This Loan.');
                    end;
                    //END Test Recovery Mode




                    //Repayment schedule
                    //RSchedule.RESET;
                    //RSchedule.SETRANGE(RSchedule."Loan No.","Loan No.");
                    //IF NOT RSchedule.FIND('-') THEN
                    //ERROR('Loan schedule must be generated first');

                    //

                    //Check if product allows multiple loans and if offset
                    LoanApp.Reset;
                    LoanApp.SetRange("Member No.", Rec."Member No.");
                    LoanApp.SetRange(Posted, true);
                    LoanApp.SetRange("Loan Product Type", Rec."Loan Product Type");
                    LoanApp.SetFilter("Outstanding Balance", '>0');
                    if LoanApp.Find('-') then begin
                        repeat
                            if ProdFac.Get(Rec."Loan Product Type") then begin
                                if ProdFac."Allow Multiple Running Loans" = false then begin
                                    LoansTopup.Reset;
                                    LoansTopup.SetRange("Loan Top Up", LoanApp."Loan No.");
                                    LoansTopup.SetRange("Loan No.", Rec."Loan No.");
                                    if not LoansTopup.Find('-') then
                                        Error('Member already has an existing Loan %1 of same product', LoanApp."Loan No.");
                                end;
                            end;
                        until LoanApp.Next = 0;
                    end;

                    //Confirm amounts
                    LoansTopup.Reset;
                    LoansTopup.SetRange(LoansTopup."Loan No.", Rec."Loan No.");
                    if LoansTopup.Find('-') then begin
                        LoansTopup.CalcSums(LoansTopup."Total Top Up");
                        TotalOffset := LoansTopup."Total Top Up";
                    end;

                    ExternalComm.Reset;
                    ExternalComm.SetRange(ExternalComm."Loan No.", Rec."Loan No.");
                    if ExternalComm.Find('-') then begin
                        ExternalComm.CalcSums(ExternalComm.Amount);
                        TotalOffset := TotalOffset + ExternalComm.Amount;
                    end;

                    if TotalOffset >= Rec."Approved Amount" then
                        Error(Text002, TotalOffset, Rec."Approved Amount");
                    //ConfirmReyments
                    LoanRepay := 0;
                    PaymentMethods.Reset;
                    PaymentMethods.SetRange(PaymentMethods."Loan No.", Rec."Loan No.");
                    PaymentMethods.SetRange(PaymentMethods."Member No.", Rec."Member No.");
                    if PaymentMethods.Find('-') then begin
                        repeat
                            LoanRepay := LoanRepay + PaymentMethods.Amount;
                        until PaymentMethods.Next = 0;
                    end;
                    if LoanRepay <> 0 then begin
                        if LoanRepay <> Rec.Repayment then
                            Error(ErrMssage);
                    end;
                    //

                    Members.Get(Rec."Member No.");
                    if Members.Status <> Members.Status::Active then
                        Error("InactiveErr:");

                    if ProdFac.Get(Rec."Loan Product Type") then begin
                        if Rec."Self Guarantee" = false then begin
                            LoanGua.Reset;
                            LoanGua.SetRange(LoanGua."Loan No", Rec."Loan No.");
                            if LoanGua.Find('-') then begin
                                repeat
                                    if Members.Get(LoanGua."Member No") then begin
                                        if (ProdFac."Max Amt on Guarantors" <> 0) and (ProdFac."Minimum Guarantors on Max Amt" = 0) then
                                            Error(Text007);
                                        if (ProdFac."Max Amt on Guarantors" = 0) and (ProdFac."Minimum Guarantors on Max Amt" <> 0) then
                                            Error(Text007);
                                        if (Rec."Approved Amount" > ProdFac."Max Amt on Guarantors") and (LoanGua.Count < (ProdFac."Minimum Guarantors on Max Amt")) then
                                            Error(Text008, ProdFac."Minimum Guarantors on Max Amt", ProdFac."Max Amt on Guarantors");
                                        if LoanGua.Count < ProdFac."Minimum Guarantors" then
                                            Error(Text006, ProdFac."Minimum Guarantors");
                                    end;
                                    LoanGua.CalcSums("Amount Guaranteed");
                                    GenSetup.Get;
                                    if GenSetup."Self Deposits(As Guarantor)" = true then begin
                                        SavAcc.Reset;
                                        SavAcc.SetRange(SavAcc."Member No.", Rec."Member No.");
                                        SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Deposit Contribution");
                                        if SavAcc.Find('-') then
                                            SavAcc.CalcFields(SavAcc."Balance (LCY)");
                                        if LoanGua."Amount Guaranteed" + SavAcc."Balance (LCY)" < Rec."Approved Amount" then
                                            Error(Text005);

                                    end else
                                        if LoanGua."Amount Guaranteed" < Rec."Approved Amount" then
                                            Error(Text005);

                                //SendSMS.SendSms(SourceType::"Loan Guarantors",Members."Mobile Phone No",'Your have guaranteed  '+"Member Name"+''+"Loan Product Type Name"+' Loan of ' +FORMAT("Approved Amount")+
                                //'. If in dispute call'+' '+CompInfo."Phone No.","Loan No.","Disbursement Account No",FALSE);

                                until LoanGua.Next = 0;
                            end else
                                Error(Text006, ProdFac."Minimum Guarantors");
                        end;
                    end;
                    CompInfo.Get;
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
            action("Re-Open Rejected Loan")
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Rejected then begin
                        if Confirm('Are you sure you want to re-open the loan?', false) = true then begin
                            Rec.Status := Rec.Status::Open;
                            Rec.Modify;
                        end;
                    end;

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
            action("Member Authorizations")
            {
                ApplicationArea = All;
                Image = Zones;
                Promoted = true;
                PromotedCategory = Category7;
                RunObject = Page "Member Authorisation List";
                RunPageLink = "Account No" = field("Member No."),
                              "Apply Loans" = filter(true);
            }
            action("Crb Report")
            {
                ApplicationArea = All;
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    DMS: Record EDMS;
                begin
                    // IF "Loans Category-SASRA"="Loans Category-SASRA"::Loss THEN BEGIN
                    // CRBAPISubmit.SubmitData(Rec,TRUE);
                    CustMembr.Reset;
                    CustMembr.SetRange(CustMembr."No.", Rec."Member No.");
                    if CustMembr.Find('-') then begin
                        //TODO  CRBAPIV2.PDFReport(CustMembr."ID No.", 4, Rec."Requested Amount");
                    end;
                end;
            }
            action("Submit crb")
            {
                ApplicationArea = All;
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    DMS: Record EDMS;
                begin
                    if Rec."Loans Category-SASRA" = Rec."loans category-sasra"::Loss then begin
                        //TODO  CRBAPISubmit.SubmitData(Rec, true);
                    end;
                end;
            }
            action("Loan [File]")
            {
                ApplicationArea = All;
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;
                Visible = false;

                trigger OnAction()
                var
                    DMS: Record EDMS;
                begin
                    DMS.Reset;
                    DMS.SetRange(DMS.Key, DMS.Key::"Loan File");
                    if DMS.Find('-') then begin
                        Hyperlink(DMS."url path" + Rec."Loan No.");
                    end;
                end;
            }
            separator(Action67)
            {
            }
            action(Statement)
            {
                ApplicationArea = All;
                Image = Customer;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    CustMembr.Reset;
                    CustMembr.SetRange(CustMembr."No.", Rec."Member No.");
                    if CustMembr.Find('-') then
                        Report.Run(39004247, true, false, CustMembr);
                end;
            }
            action(approved)
            {
                ApplicationArea = All;
                Visible = false;

                trigger OnAction()
                begin

                    Rec.Status := Rec.Status::Approved;
                    Rec.Modify;
                end;
            }
            action(Application)
            {
                ApplicationArea = All;
                Caption = 'Reopen Loan';

                trigger OnAction()
                begin

                    Rec.Status := Rec.Status::Open;
                    Rec.Modify;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        StatusControl
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
        StatusControl;
    end;

    trigger OnClosePage()
    begin
        Rec."Discounted Amount" := 0;
        Rec.Modify;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        StatusControl
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        StatusControl
    end;

    trigger OnOpenPage()
    begin
        StatusControl;
    end;

    var
        Text001: label 'Status Must Be Open';
        SMSMessages: Record "M-SACCO SMS Messages";
        CustMembr: Record Members;
        LoanProcess: Codeunit "Loans Process";
        UpdateMember: Codeunit "DCS Management";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        GetScore: Codeunit "DCS Management";
        LoansR: Record Loans;
        LoanAmount: Decimal;
        InterestRate: Decimal;
        RepayPeriod: Integer;
        LBalance: Decimal;
        RunDate: Date;
        InstalNo: Decimal;
        RepayInterval: DateFormula;
        TotalMRepay: Decimal;
        LInterest: Decimal;
        LPrincipal: Decimal;
        RepayCode: Code[40];
        GrPrinciple: Integer;
        GrInterest: Integer;
        QPrinciple: Decimal;
        QCounter: Integer;
        InPeriod: DateFormula;
        InitialInstal: Integer;
        InitialGraceInt: Integer;
        RSchedule: Record "Loan Repayment Schedule";
        LoanApp: Record Loans;
        PartialSched: Record "Partial Disbursement Schedule";
        AmtErr: label 'Amount for partial disbursement and amount to disburse must be equal to approved amount';
        AppraisalDetailsSetup: Record "Prod. Appraisal Salary Set-up";
        AppraisalSalDetails: Record "Appraisal Salary Details";
        LReq: Record "Loan Mandatory Requirements";
        LoanGua: Record "Loan Guarantors and Security";
        Coll: Record "Loan Collateral";
        Found: Boolean;
        SecErr: label 'You have not provided neither collateral nor guarantors';
        SavAcc: Record "Savings Accounts";
        DepErr: label 'This member does not have a deposit account';
        SalErr: label 'Salary information is expected';
        ApplDocs: Record "Product Documents";
        LoanReqDocs: Record "Loan Required Documents";
        BusinessIncome: Record "Business Income";
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes";
        Members: Record Members;
        LoansTopup: Record "Loans Top up";
        ExternalComm: Record "Other Commitements Clearance";
        TotalOffset: Decimal;
        Text002: label 'Total offset of %1 is more than approved amount of %2';
        ProdFac: Record "Product Factory";
        Text003: label 'Loan Account is invalid. Please Create a Loan Account';
        Vend: Record Vendor;
        GLAcc: Record "G/L Account";
        Text004: label 'The fund is already exhausted';
        PaymentMethods: Record "Payment Methods";
        LoanRepay: Decimal;
        ErrMssage: label 'Repayment distribution is not equal to the loan repayment amount';
        Text005: label 'Amount guaranteed is less than approved amount';
        Text006: label 'Minimum number of guarantors not provided. They should be at least %1';
        Text007: label 'Both Minimum Guarantors on Max Amt and Max Amt on Guarantors must be defined';
        Text008: label 'The number of guarantors expected is less than the expected number of %1 where amount is more than %2';
        "InactiveErr:": label 'This member is not active thus cannot qualify for a loan';
        RepMethods: Record "Payment Methods";
        CompInfo: Record "Company Information";
        Text009: label 'This product requires salary details';
        EndDateSalo: Date;
        SalProc: Record "Salary Lines";
        Text010: label 'This member does not receive salary through the sacco';
        Text011: label 'There are documents to be provided : %1';
        BusAppr: Record "Financial Appraisal setup";
        BusApprDet: Record "Business Loan Appraisal";
        TotalLoans: Decimal;
        GenSetup: Record "General Set-Up";
        Cust: Record Customer;
        Text012: label 'The employer code is missing';
        Text013: label 'Standing order must be provided for this loan';
        "******************************************************Controls": Integer;
        ApplicationDetailsEdit: Boolean;
        DisbursementEdit: Boolean;
        ApprovedEdit: Boolean;
        PRPeriodTransactions: Record "PR Period Transactions";
        PRPeriodTrans: Record "PR Period Transactions";
        Recovery: Record "Loan Recovery Modes";
        PartialDisbV: Boolean;
        FactoredInstallments: Integer;
    //TODO CRBAPISubmit: Codeunit "CRB API Submit";
    //TODO CRBAPIV2: Codeunit "CRB API V2";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;

    local procedure ValidateReq()
    begin
        if ProdFac.Get(Rec."Loan Product Type") and (Rec."Loan Product Type" <> 'L07') then begin
            if CopyStr(ProdFac."Account No. Prefix", 1, 2) <> CopyStr(Rec."Loan Account", 1, 2) then
                Error(Text003);
        end;


        //Required documents
        LoanReqDocs.Reset;
        LoanReqDocs.SetRange("Loan No.", Rec."Loan No.");
        if LoanReqDocs.Find('-') then begin
            repeat
                if (LoanReqDocs."Provided ?" = LoanReqDocs."provided ?"::" ") or (LoanReqDocs."Provided ?" = LoanReqDocs."provided ?"::No) then
                    Error(Text011, LoanReqDocs.Description);
            until LoanReqDocs.Next = 0;
        end;

        //Check if external funds and confirm if funds are available
        if ProdFac."Source of Funds" = ProdFac."source of funds"::"External Fund" then begin
            ProdFac.TestField("Source Of Funds No.");
            if Vend.Get(ProdFac."Source Of Funds No.") then begin
                Vend.CalcFields("Balance (LCY)");
                if GLAcc.Get(ProdFac."Loan  Account [G/L]") then begin
                    GLAcc.CalcFields(Balance);
                end;

                if (GLAcc.Balance + Rec."Approved Amount") > Vend."Balance (LCY)" then
                    Error(Text004);

            end;
        end;
        LReq.Reset;
        LReq.SetRange(LReq."Loan No.", Rec."Loan No.");
        if LReq.Find('-') then begin
            case LReq."Mandatory Requirement" of

                LReq."mandatory requirement"::"Business Income":
                    begin

                    end;
                LReq."mandatory requirement"::"Collateral or Guarantors":
                    begin
                        Found := false;
                        LoanGua.Reset;
                        LoanGua.SetRange(LoanGua."Loan No", Rec."Loan No.");
                        if LoanGua.Find('-') then
                            Found := true;

                        Coll.Reset;
                        Coll.SetRange(Coll."Loan No.", Rec."Loan No.");
                        if Coll.Find('-') then
                            Found := true;

                        if Found = false then
                            Error(SecErr);

                    end;
                LReq."mandatory requirement"::"Member Deposits":
                    begin
                        SavAcc.Reset;
                        SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Deposit Contribution");
                        SavAcc.SetRange(SavAcc."Member No.", Rec."Member No.");
                        if not SavAcc.Find('-') then begin
                            Error(DepErr);
                        end;

                    end;
                LReq."mandatory requirement"::Salary:
                    begin
                        AppraisalSalDetails.Reset;
                        AppraisalSalDetails.SetRange(AppraisalSalDetails."Loan No", Rec."Loan No.");
                        if AppraisalSalDetails.Find('-') then begin
                            AppraisalSalDetails.CalcSums(AppraisalSalDetails.Amount);
                            if AppraisalSalDetails.Amount = 0 then
                                Error(SalErr);
                        end else
                            Error(SalErr);

                    end;
            end;
        end;
    end;


    procedure StatusControl()
    begin
        case Rec.Status of
            Rec.Status::Open:
                begin
                    ApplicationDetailsEdit := true;
                    DisbursementEdit := true;
                    ApprovedEdit := false;
                end;

            Rec.Status::Pending, Rec.Status::Rejected:
                begin
                    ApplicationDetailsEdit := false;
                    DisbursementEdit := false;
                end;
            Rec.Status::Approved:
                begin
                    ApprovedEdit := true;
                    ApplicationDetailsEdit := false;
                    DisbursementEdit := false;
                end;
        end;
        if Rec."Mode of Disbursement" = Rec."mode of disbursement"::"Partial Disbursement" then
            PartialDisbV := true else
            PartialDisbV := false;
    end;
}

