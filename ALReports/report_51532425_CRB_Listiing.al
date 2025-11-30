#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532425 "CRB Listiing"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/CRB Listiing.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans;Loans)
        {
            RequestFilterFields = "Loans Category-SASRA";
            column(ReportForNavId_2; 2)
            {
            }
            column(LoanNo_Loans;Loans."Loan No.")
            {
            }
            column(LoanProductType_Loans;Loans."Loan Product Type")
            {
            }
            column(ApplicationDate_Loans;Loans."Application Date")
            {
            }
            column(MemberNo_Loans;Loans."Member No.")
            {
            }
            column(RequestedAmount_Loans;Loans."Requested Amount")
            {
            }
            column(ApprovedAmount_Loans;Loans."Approved Amount")
            {
            }
            column(Interest_Loans;Loans.Interest)
            {
            }
            column(MemberName_Loans;Loans."Member Name")
            {
            }
            column(ApprovalDate_Loans;Loans."Approval Date")
            {
            }
            column(Installments_Loans;Loans.Installments)
            {
            }
            column(DisbursementDate_Loans;Loans."Disbursement Date")
            {
            }
            column(ModeofDisbursement_Loans;Loans."Mode of Disbursement")
            {
            }
            column(GracePeriod_Loans;Loans."Grace Period")
            {
            }
            column(InstallmentPeriod_Loans;Loans."Installment Period")
            {
            }
            column(Repayment_Loans;Loans.Repayment)
            {
            }
            column(LoanProductTypeName_Loans;Loans."Loan Product Type Name")
            {
            }
            column(Posted_Loans;Loans.Posted)
            {
            }
            column(AmountToDisburse_Loans;Loans."Amount To Disburse")
            {
            }
            column(FullyDisbursed_Loans;Loans."Fully Disbursed")
            {
            }
            column(NewInterestRate_Loans;Loans."New Interest Rate")
            {
            }
            column(NewNoofInstallment_Loans;Loans."New No. of Installment")
            {
            }
            column(NewGracePeriod_Loans;Loans."New Grace Period")
            {
            }
            column(NewInstallmentPeriod_Loans;Loans."New Installment Period")
            {
            }
            column(LoanBalanceatRescheduling_Loans;Loans."Loan Balance at Rescheduling")
            {
            }
            column(LoanRescheduled_Loans;Loans."Loan Rescheduled")
            {
            }
            column(DateRescheduled_Loans;Loans."Date Rescheduled")
            {
            }
            column(Rescheduleby_Loans;Loans."Reschedule by")
            {
            }
            column(InterestCalculationMethod_Loans;Loans."Interest Calculation Method")
            {
            }
            column(DateFilter_Loans;Loans."Date Filter")
            {
            }
            column(MaxInstallments_Loans;Loans."Max. Installments")
            {
            }
            column(MaxLoanAmount_Loans;Loans."Max. Loan Amount")
            {
            }
            column(LoanCycle_Loans;Loans."Loan Cycle")
            {
            }
            column(TotalDisbursed_Loans;Loans."Total Disbursed")
            {
            }
            column(RepaymentStartDate_Loans;Loans."Repayment Start Date")
            {
            }
            column(Expected_Completion_Date;Loans."Expected Date of Completion")
            {
            }
            column(DisbursementAccountNo_Loans;Loans."Disbursement Account No")
            {
            }
            column(StaffNo_Loans;Loans."Staff No")
            {
            }
            column(Source_Loans;Loans.Source)
            {
            }
            column(Remarks_Loans;Loans.Remarks)
            {
            }
            column(Advice_Loans;Loans.Advice)
            {
            }
            column(Defaulted_Loans;Loans.Defaulted)
            {
            }
            column(CapturedBy_Loans;Loans."Captured By")
            {
            }
            column(LastAdviceDate_Loans;Loans."Last Advice Date")
            {
            }
            column(AdviceType_Loans;Loans."Advice Type")
            {
            }
            column(LoansCategorySASRA_Loans;Loans."Loans Category-SASRA")
            {
            }
            column(CurrencyCode_Loans;Loans."Currency Code")
            {
            }
            column(CurrencyFilter_Loans;Loans."Currency Filter")
            {
            }
            column(ApplnbetweenCurrencies_Loans;Loans."Appln. between Currencies")
            {
            }
            column(ExpectedDateofCompletion_Loans;Loans."Expected Date of Completion")
            {
            }
            column(RecoveryMode_Loans;Loans."Recovery Mode")
            {
            }
            column(RepaymentFrequency_Loans;Loans."Repayment Frequency")
            {
            }
            column(Status_Loans;Loans.Status)
            {
            }
            column(LoanRejectionReason_Loans;Loans."Loan Rejection Reason")
            {
            }
            column(RecommendedAmount_Loans;Loans."Recommended Amount")
            {
            }
            column(ResponsibilityCenter_Loans;Loans."Responsibility Center")
            {
            }
            column(LoanAccount_Loans;Loans."Loan Account")
            {
            }
            column(LoanSpan_Loans;Loans."Loan Span")
            {
            }
            column(NoSeries_Loans;Loans."No. Series")
            {
            }
            column(OutstandingBalance_Loans;Loans."Outstanding Balance")
            {
            }
            column(OutstandingInterest_Loans;Loans."Outstanding Interest")
            {
            }
            column(OutstandingBills_Loans;Loans."Outstanding Bills")
            {
            }
            column(AllPostingthroughSavingsAc_Loans;Loans."All Posting through Savings Ac")
            {
            }
            column(LoanPrincipleRepayment_Loans;Loans."Loan Principle Repayment")
            {
            }
            column(LoanInterestRepayment_Loans;Loans."Loan Interest Repayment")
            {
            }
            column(EmployerCode_Loans;Loans."Employer Code")
            {
            }
            column(ComputeInterestDueonPostin_Loans;Loans."Compute Interest Due on Postin")
            {
            }
            column(DiscountedLoanNo_Loans;Loans."Discounted Loan No.")
            {
            }
            column(DiscountedAmount_Loans;Loans."Discounted Amount")
            {
            }
            column(ShareBoostedAmount_Loans;Loans."Share Boosted Amount")
            {
            }
            column(GlobalDimension1Code_Loans;Loans."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_Loans;Loans."Global Dimension 2 Code")
            {
            }
            column(DisbursementDestination_Loans;Loans."Disbursement Destination")
            {
            }
            column(AlreadySuggested_Loans;Loans."Already Suggested")
            {
            }
            column(ResponsibilityCentre_Loans;Loans."Responsibility Centre")
            {
            }
            column(RecoveredLoan_Loans;Loans."Recovered Loan")
            {
            }
            column(BatchNo_Loans;Loans."Batch No.")
            {
            }
            column(SelfGuarantee_Loans;Loans."Self Guarantee")
            {
            }
            column(AppraisalFee_Loans;Loans."Appraisal Fee")
            {
            }
            column(RecoveryPriority_Loans;Loans."Recovery Priority")
            {
            }
            column(EmployerLoanNo_Loans;Loans."Employer Loan No.")
            {
            }
            column(BoostDeposits_Loans;Loans."Boost Deposits")
            {
            }
            column(MemberDeposits_Loans;Loans."Member Deposits")
            {
            }
            column(PartialDisbursementAmount_Loans;Loans."Partial Disbursement Amount")
            {
            }
            column(DummyAppraisal_Loans;Loans."Dummy Appraisal")
            {
            }
            column(PrinciplePaid_Loans;Loans."Principle Paid")
            {
            }
            column(InterestPaid_Loans;Loans."Interest Paid")
            {
            }
            column(LastPayDate;CreditLedgerEntry."Posting Date")
            {
            }
            column(LastAmtPaid;CreditLedgerEntry."Credit Amount")
            {
            }
            column(DaysinArrears;DaysinArrears)
            {
            }
            column(InstinArrears;InstinArrears)
            {
            }
            column(ArrearsAmt;ArrearsAmt)
            {
            }
            column(P;P)
            {
            }
            column(AccStDate;AccStDate)
            {
            }
            column(Security;Security)
            {
            }
            dataitem(Members;Members)
            {
                DataItemLink = "No."=field("Member No.");
                RequestFilterFields = "No.";
                column(ReportForNavId_3; 3)
                {
                }
                column(FName;Members."First Name")
                {
                }
                column(SName;Members."Second Name")
                {
                }
                column(LName;Members."Last Name")
                {
                }
                column(DateofBirth;Members."Date of Birth")
                {
                }
                column(Gender;Gender1)
                {
                }
                column(MaritalStatus;Members."Marital Status")
                {
                }
                column(IDNo;Members."ID No.")
                {
                }
                column(MobilePhoneNo;Members."Mobile Phone No")
                {
                }
                column(OurAccountNo;Members."Our Account No.")
                {
                }
                column(City;Members.City)
                {
                }
                column(CurrentAddress;Members."Current Address")
                {
                }
                column(PostCode;Members."Post Code")
                {
                }
                column(PINNumber;Members."P.I.N Number")
                {
                }
                column(EMail;Members."E-Mail")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                case Loans."Loans Category-SASRA" of
                  Loans."loans category-sasra"::Perfoming:
                    P := 'A';
                  Loans."loans category-sasra"::Watch:
                    P := 'B';
                  Loans."loans category-sasra"::Substandard:
                    P := 'C';
                  Loans."loans category-sasra"::Doubtful:
                    P := 'D';
                  Loans."loans category-sasra"::Loss:
                    P := 'E';
                end;

                Members1.Reset;
                Members1.SetRange(Members1."No.",Loans."Member No.");
                if Members1.Find('-') then begin
                  Gender1 := '';
                  if Members1.Gender = Members1.Gender::Male then Gender1 := 'M'
                  else if Members1.Gender = Members1.Gender::Female then Gender1 := 'F';
                end;

                Loans.CalcFields("Outstanding Balance","Outstanding Interest");

                LoanGuarantorsandSecurity.Reset;
                LoanGuarantorsandSecurity.SetRange(LoanGuarantorsandSecurity."Loan No",Loans."Loan No.");
                if LoanGuarantorsandSecurity.Find('-') then
                  Security := Format(LoanGuarantorsandSecurity."Guarantor Type");

                CreditLedgerEntry.Reset;
                CreditLedgerEntry.SetRange(CreditLedgerEntry."Loan No",Loans."Loan No.");
                if CreditLedgerEntry.FindLast then
                  DaysinArrears := Today -Loans."Expected Date of Completion";
                  //DaysinArrears := TODAY - Loans."Disbursement Date";
                  //DaysinArrears := TODAY - CreditLedgerEntry."Posting Date";

                ArrearsAmt := ROUND((Loans.Repayment/30) * DaysinArrears,1);
                InstinArrears := ROUND((Loans."Outstanding Balance"/Loans."Approved Amount") * (Loans.Installments),1,'=');
            end;

            trigger OnPreDataItem()
            begin
                P := '';
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        AccStDate := Today;
    end;

    var
        CreditLedgerEntry: Record "Credit Ledger Entry";
        DaysinArrears: Integer;
        CreditLedgerEntry2: Record "Credit Ledger Entry";
        AmountPaid: Decimal;
        ExpectedAmt: Decimal;
        LoanRepaymentSchedule: Record "Loan Repayment Schedule";
        ArrearsAmt: Decimal;
        Security: Code[20];
        LoanGuarantorsandSecurity: Record "Loan Guarantors and Security";
        P: Code[10];
        Gender1: Code[10];
        AccStDate: Date;
        Members1: Record Members;
        InstinArrears: Decimal;
}
