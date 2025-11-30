#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532274 "Loans Posted"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = Loans;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                }
                field("Loan Product Type"; Rec."Loan Product Type")
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("Approved Amount"; Rec."Approved Amount")
                {
                    ApplicationArea = All;
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                }
                field("Approval Date"; Rec."Approval Date")
                {
                    ApplicationArea = All;
                }
                field(Installments; Rec.Installments)
                {
                    ApplicationArea = All;
                }
                field("Disbursement Date"; Rec."Disbursement Date")
                {
                    ApplicationArea = All;
                }
                field("Loan Principle Repayment"; Rec."Loan Principle Repayment")
                {
                    ApplicationArea = All;
                }
                field("Loan Interest Repayment"; Rec."Loan Interest Repayment")
                {
                    ApplicationArea = All;
                }
                field(Repayment; Rec.Repayment)
                {
                    ApplicationArea = All;
                }
                field("Charge Upfront Interest"; Rec."Charge Upfront Interest")
                {
                    ApplicationArea = All;
                }
                field("Repayment Frequency"; Rec."Repayment Frequency")
                {
                    ApplicationArea = All;
                }
                field(Interest; Rec.Interest)
                {
                    ApplicationArea = All;
                }
                field("New Interest Rate"; Rec."New Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("New No. of Installment"; Rec."New No. of Installment")
                {
                    ApplicationArea = All;
                }
                field("Loan Rescheduled"; Rec."Loan Rescheduled")
                {
                    ApplicationArea = All;
                }
                field("Amount To Disburse"; Rec."Amount To Disburse")
                {
                    ApplicationArea = All;
                }
                field("Interest Calculation Method"; Rec."Interest Calculation Method")
                {
                    ApplicationArea = All;
                }
                field("Disbursement Account No"; Rec."Disbursement Account No")
                {
                    ApplicationArea = All;
                }
                field("Staff No"; Rec."Staff No")
                {
                    ApplicationArea = All;
                }
                field("Captured By"; Rec."Captured By")
                {
                    ApplicationArea = All;
                }
                field("Loans Category-SASRA"; Rec."Loans Category-SASRA")
                {
                    ApplicationArea = All;
                }
                field("Expected Date of Completion"; Rec."Expected Date of Completion")
                {
                    ApplicationArea = All;
                }
                field("Last Principal Pay Date"; Rec."Last Principal Pay Date")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Interest"; Rec."Outstanding Interest")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Bills"; Rec."Outstanding Bills")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Generate Repayment  Schedule")
            {
                ApplicationArea = All;
                Image = ReceivableBill;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    LoanApp: Record Loans;
                begin
                    //Delete schedule
                    RSchedule.Reset;
                    RSchedule.SetRange(RSchedule."Loan No.", Rec."Loan No.");
                    RSchedule.DeleteAll;

                    QCounter := 0;
                    QCounter := 3;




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

                        InstalNo := 0;

                        case LoansR.GetRepaymentFrequency(LoansR."Loan No.") of
                            'Daily':
                                FactoredInstallments := ROUND(LoansR.Installments * 30, 1, '>');

                            'Weekly':
                                FactoredInstallments := ROUND(LoansR.Installments * 4, 1, '>');

                            'Monthly':
                                FactoredInstallments := LoansR.Installments;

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

                        repeat
                            InstalNo := InstalNo + 1;




                            //kma
                            if Rec."Interest Calculation Method" = Rec."interest calculation method"::Amortised then begin
                                Rec.TestField(Rec.Interest);
                                Rec.TestField(Rec.Installments);
                                TotalMRepay := ROUND((InterestRate / 12 / 100) / (1 - Power((1 + (InterestRate / 12 / 100)), -(RepayPeriod))) * (LoanAmount), 0.0001, '>');
                                LInterest := ROUND(LBalance / 100 / 12 * InterestRate, 0.0001, '>');
                                LPrincipal := TotalMRepay - LInterest;
                            end;

                            if Rec."Interest Calculation Method" = Rec."interest calculation method"::"Straight Line" then begin
                                Rec.TestField(Rec.Interest);
                                Rec.TestField(Rec.Installments);
                                LPrincipal := LoanAmount / RepayPeriod;
                                LInterest := (InterestRate / 12 / 100) * LoanAmount;
                                //Grace Period Interest
                                //LInterest:=(LInterest*InitialInstal)/(InitialInstal-InitialGraceInt);
                            end;

                            if Rec."Interest Calculation Method" = Rec."interest calculation method"::"Reducing Balance" then begin
                                if Rec.Interest = 0 then Rec.Interest := Rec."Loan Interest Repayment";
                                Rec.TestField(Rec.Interest);
                                Rec.TestField(Rec.Installments);
                                LPrincipal := LoanAmount / RepayPeriod;
                                LInterest := (InterestRate / 12 / 100) * LBalance;
                            end;

                            if Rec."Interest Calculation Method" = Rec."interest calculation method"::"Reducing Flat" then begin
                                Rec.TestField(Rec.Repayment);
                                if LBalance < Rec.Repayment then
                                    LPrincipal := LBalance
                                else
                                    LPrincipal := Rec.Repayment;
                                LInterest := Rec.Interest;
                            end;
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
                        Report.Run(51532297, true, true, LoanApp);
                end;
            }
            action("Repayment Method")
            {
                ApplicationArea = All;
                Image = Payment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Loan Payment Method";
                RunPageLink = "Loan No." = field("Loan No."),
                              "Member No." = field("Member No.");

                trigger OnAction()
                begin
                    /*
                    IF "Appraisal Parameter Type"="Appraisal Parameter Type"::"Check Off" THEN BEGIN
                      RepMethods.RESET;
                      RepMethods.SETRANGE("Loan No.","Loan No.");
                        IF NOT RepMethods.FIND('-') THEN BEGIN
                           RepMethods."Loan No.":="Loan No.";
                           RepMethods.Amount:=Repayment;
                           RepMethods."Member No.":="Member No.";
                           RepMethods."Payment Method":=RepMethods."Payment Method"::Checkoff;
                           RepMethods.INSERT;
                        END;
                    END;
                    */

                end;
            }
            separator(Action29)
            {
            }
            action("Guarantors & Security")
            {
                ApplicationArea = All;
                Caption = 'Guarantors& Security';
                Image = ItemGroup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Loan Guarantors and Security";
                RunPageLink = "Loan No" = field("Loan No.");
                RunPageMode = View;
            }
            action("Loan [File]")
            {
                ApplicationArea = All;
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;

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
            action("Member Card")
            {
                ApplicationArea = All;
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Member Single";
                RunPageLink = "No." = field("Member No.");
            }
            action("Recovery Modes")
            {
                ApplicationArea = All;
                Image = ReceivableBill;
                Promoted = true;
                RunObject = Page "Loan Recovery Modes";
                RunPageLink = "Loan No." = field("Loan No.");
            }
            action("SUBMIT CRB ")
            {
                ApplicationArea = All;
                Image = Document;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    DMS: Record EDMS;
                begin
                    //IF "Loans Category-SASRA"="Loans Category-SASRA"::Loss
                    // THEN BEGIN
                    //TODO  CRBAPISubmit.SubmitData(Rec, false);
                    // END;
                end;
            }
        }
    }

    var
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
        AppraisalDetailsSetup: Record "Appraisal Salary Set-up";
        AppraisalSalDetails: Record "Appraisal Salary Details";
        LReq: Record "Loan Mandatory Requirements";
        LoanGua: Record "Loan Guarantors and Security";
        Coll: Record "Loan Collateral";
        Found: Boolean;
        SavAcc: Record "Savings Accounts";
        ApplDocs: Record "Product Documents";
        LoanReqDocs: Record "Loan Required Documents";
        BusinessIncome: Record "Business Income";
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes";
        Members: Record Members;
        LoansTopup: Record "Loans Top up";
        ExternalComm: Record "Other Commitements Clearance";
        TotalOffset: Decimal;
        ProdFac: Record "Product Factory";
        Vend: Record Vendor;
        GLAcc: Record "G/L Account";
        PaymentMethods: Record "Payment Methods";
        LoanRepay: Decimal;
        RepMethods: Record "Payment Methods";
        CompInfo: Record "Company Information";
        EndDateSalo: Date;
        SalProc: Record "Salary Lines";
        FactoredInstallments: Decimal;
    //TODO CRBAPISubmit: Codeunit "CRB API Submit";
}

