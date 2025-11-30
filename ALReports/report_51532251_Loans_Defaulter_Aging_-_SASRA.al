#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532251 "Loans Defaulter Aging - SASRA"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loans Defaulter Aging - SASRA.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans; Loans)
        {
            CalcFields = "Loans Category-SASRA", "Outstanding Balance", "Outstanding Bills";
            DataItemTableView = sorting("Loan No.") where(Posted = const(true), "Outstanding Balance" = filter(> 0));
            RequestFilterFields = Source, "Loan Product Type", "Outstanding Balance", "Date Filter";
            column(ReportForNavId_4645; 4645)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(USERID; UserId)
            {
            }
            column(Loans__Loan__No__; Loans."Loan No.")
            {
            }
            column(MemberNO; Loans."Member No.")
            {
            }
            column(Loans__Loan_Product_Type_; Loans."Loan Product Type")
            {
            }
            column(Loans_Loans__Staff_No_; Loans."Staff No")
            {
            }
            column(Loans__Client_Name_; Loans."Member Name")
            {
            }
            column(Loans_Loans__Outstanding_Balance_; Loans."Outstanding Balance")
            {
            }
            column(V2Month_; "2Month")
            {
            }
            column(V3Month_; "3Month")
            {
            }
            column(Over3Month; Over3Month)
            {
            }
            column(V1Month_; "1Month")
            {
            }
            column(V0Month_; "0Month")
            {
            }
            column(Loans_Loans__Outstanding_Balance__Control1000000016; Loans."Outstanding Balance")
            {
            }
            column(Loans__Approved_Amount_; Loans."Approved Amount")
            {
            }
            column(V1MonthC_; "1MonthC")
            {
            }
            column(V2MonthC_; "2MonthC")
            {
            }
            column(V3MonthC_; "3MonthC")
            {
            }
            column(Over3MonthC; Over3MonthC)
            {
            }
            column(NoLoans; NoLoans)
            {
            }
            column(GrandTotal; GrandTotal)
            {
            }
            column(V0Month__Control1102760031; "0Month")
            {
            }
            column(V1Month__Control1102760032; "1Month")
            {
            }
            column(V2Month__Control1102760033; "2Month")
            {
            }
            column(V3Month__Control1102760034; "3Month")
            {
            }
            column(Over3Month_Control1102760035; Over3Month)
            {
            }
            column(V0MonthC_; "0MonthC")
            {
            }
            column(Loans_Aging_Analysis__SASRA_Caption; Loans_Aging_Analysis__SASRA_CaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Loans__Loan__No__Caption; Loans.FieldCaption(Loans."Loan No."))
            {
            }
            column(Loan_TypeCaption; Loan_TypeCaptionLbl)
            {
            }
            column(Staff_No_Caption; Staff_No_CaptionLbl)
            {
            }
            column(Loans__Client_Name_Caption; Loans.FieldCaption(Loans."Member Name"))
            {
            }
            column(Oustanding_BalanceCaption; Oustanding_BalanceCaptionLbl)
            {
            }
            column(PerformingCaption; PerformingCaptionLbl)
            {
            }
            column(V1___30_Days_Caption; V1___30_Days_CaptionLbl)
            {
            }
            column(V0_Days_Caption; V0_Days_CaptionLbl)
            {
            }
            column(WatchCaption; WatchCaptionLbl)
            {
            }
            column(V31___180_Days_Caption; V31___180_Days_CaptionLbl)
            {
            }
            column(SubstandardCaption; SubstandardCaptionLbl)
            {
            }
            column(V181___360_Days_Caption; V181___360_Days_CaptionLbl)
            {
            }
            column(DoubtfulCaption; DoubtfulCaptionLbl)
            {
            }
            column(Over_360_DaysCaption; Over_360_DaysCaptionLbl)
            {
            }
            column(LossCaption; LossCaptionLbl)
            {
            }
            column(TotalsCaption; TotalsCaptionLbl)
            {
            }
            column(CountCaption; CountCaptionLbl)
            {
            }
            column(Grand_TotalCaption; Grand_TotalCaptionLbl)
            {
            }
            column(RelationshipManager; RelationManager)
            {
            }
            column(DaysArrears; DaysArrears)
            {
            }
            column(SalesPerson_Loans; Loans."Sales Person")
            {
            }
            column(ReferredBy_Loans; Loans."Referred By")
            {
            }
            column(Phoneno; PhoneNo)
            {
            }
            column(DaysDefaulted; DaysDefaulted)
            {
            }
            dataitem(SASRACategorization; "SASRA Categorization")
            {
                DataItemLink = "Loan No." = field("Loan No.");
                column(ReportForNavId_6; 6)
                {
                }
                column(DefaultedMonths_SASRACategorization; SASRACategorization."Defaulted Months")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                "0Month" := 0;
                "1Month" := 0;
                "2Month" := 0;
                "3Month" := 0;
                Over3Month := 0;
                "Amount Paid" := 0;
                CountDays := 0;
                DaysArrears := 0;
                ExpectedRepayment := 0;
                PastInstallments := 0;
                DateDiff := 0;
                ExpectedBal := 0;
                ExpectedPaid := 0;
                InstallmentsPaid := 0;
                AmtPaid := 0;
                InterestPaid := 0;
                PrinciplePaid := 0;
                CountMonths2 := 0;
                DaysDefaulted := 0;

                if Loans."Outstanding Balance" <> 0 then begin

                    if Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Perfoming then begin
                        "0Month" := Loans."Outstanding Balance";
                        Over3MonthC := Over3MonthC + 1;

                    end else if Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Watch then begin
                        "1Month" := Loans."Outstanding Balance";
                        "1MonthC" := "1MonthC" + 1;

                    end else if Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Substandard then begin
                        "2Month" := Loans."Outstanding Balance";
                        "2MonthC" := "2MonthC" + 1;

                    end else if Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Doubtful then begin
                        "3Month" := Loans."Outstanding Balance";
                        "3MonthC" := "3MonthC" + 1;

                    end else if Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Loss then begin
                        Over3Month := Loans."Outstanding Balance";
                        Over3MonthC := Over3MonthC + 1;

                    end;
                end;

                GrandTotal := GrandTotal + Loans."Outstanding Balance";


                if ("1Month" + "2Month" + "3Month" + Over3Month) > 0 then
                    NoLoans := NoLoans + 1;

                if HREmployees.Get(Loans."Relationship Manager") then
                    RelationManager := HREmployees."First Name" + '' + HREmployees."Middle Name" + '' + HREmployees."Last Name"
                else
                    RelationManager := '';

                if Loans."Disbursement Date" <> 0D then DateDiff := AsAt - Loans."Disbursement Date";
                //MESSAGE(FORMAT(DateDiff));
                ProductFac.Get(Loans."Loan Product Type");
                if ProductFac."Annual Loan" = true then begin
                    DaysArrears :=/*DateDiff-360//*/ROUND(((DateDiff - 360)), 1, '<')
                end else
                    if ProductFac."Annual Loan" = false then begin
                        if Loans.Repayment <> 0 then
                            PastInstallments := ROUND((Loans."Outstanding Bills") / (Loans.Repayment * 12), 1, '>');//ROUND((DateDiff/30),1,'<');


                        // IF PastInstallments<0 THEN PastInstallments:=1
                        // ELSE PastInstallments:=PastInstallments;
                        //
                        // ExpectedPayments:=PastInstallments*Loans.Repayment;
                        //
                        // ActualPay:=Loans."Approved Amount"-Loans."Outstanding Balance";
                        // Defaultedamounts:=ExpectedPayments-ActualPay;

                        // IF Loans."Loan Principle Repayment"=0 THEN DefaultedInstallments:=(Defaultedamounts/1)
                        // ELSE DefaultedInstallments:=Defaultedamounts/Loans."Loan Principle Repayment";
                        //

                        DaysArrears := ROUND(PastInstallments, 1, '>');//{DateDiff-30;//}ROUND((DateDiff-30),1,'<');
                    end;
                if DaysArrears < 0 then
                    DaysArrears := 0;
                //mk
                Members.Reset;
                Members.SetRange("No.", Loans."Member No.");
                if Members.Find('-') then begin
                    PhoneNo := Members."Mobile Phone No";
                end;

                //For the sake of defaulted days
                RSchedule.Reset;
                RSchedule.SetCurrentkey("Repayment Date");
                RSchedule.SetAscending("Repayment Date", true);
                RSchedule.SetFilter("Repayment Date", '..%1', AsAt);
                RSchedule.SetRange(RSchedule."Loan No.", Loans."Loan No.");
                if RSchedule.FindFirst then begin
                    RSchedule.CalcSums("Principal Repayment");
                    ExpectedPaid := RSchedule."Principal Repayment";
                    InstallmentsPaid := RSchedule.Count;
                end;

                CreditLedgerEntry.Reset;
                CreditLedgerEntry.SetRange("Loan No", Loans."Loan No.");
                CreditLedgerEntry.SetFilter(CreditLedgerEntry."Posting Date", '..%1', AsAt);
                CreditLedgerEntry.SetRange("Transaction Type", CreditLedgerEntry."transaction type"::Repayment);
                if CreditLedgerEntry.FindFirst then begin
                    CreditLedgerEntry.CalcSums(Amount);

                    PrinciplePaid := Abs(CreditLedgerEntry.Amount);
                end;

                CreditLedgerEntry.Reset;
                CreditLedgerEntry.SetRange("Loan No", Loans."Loan No.");
                CreditLedgerEntry.SetFilter(CreditLedgerEntry."Posting Date", '..%1', AsAt);
                CreditLedgerEntry.SetRange("Transaction Type", CreditLedgerEntry."transaction type"::"Interest Paid");
                if CreditLedgerEntry.FindFirst then begin
                    CreditLedgerEntry.CalcSums(Amount);

                    InterestPaid := Abs(CreditLedgerEntry.Amount);
                end;

                AmtPaid := PrinciplePaid + InterestPaid;
                PrinciplePaid := Loans."Approved Amount" - Loans."Outstanding Balance";
                AmtDefaulted := ROUND(ExpectedPaid - PrinciplePaid, 0.01, '=');
                /*IF AmtDefaulted<0 THEN AmtDefaulted:=0;
                CountMonths2:=ROUND((AmtDefaulted/Loans."Loan Principle Repayment"),1,'>');
                
                IF CountMonths2<0 THEN CountMonths2:=0;
                
                DaysDefaulted:= ROUND(CountMonths2/30,1,'>');*/

                if AmtDefaulted < 0 then AmtDefaulted := 0;
                if Loans."Loan Principle Repayment" > 0 then
                    CountMonths2 := ROUND((AmtDefaulted / Loans."Loan Principle Repayment"), 1, '>');

                /*//for loans that havent paid any principle
                IF Loans."Loan Principle Repayment" < 0 THEN
                CountMonths2:=ROUND((Loans."Outstanding Balance"/Loans."Loan Principle Repayment"),1,'>');
                //for loans that havent paid any principle*/
                if Loans."Loans Category-SASRA" <> Loans."loans category-sasra"::Perfoming then begin
                    if CountMonths2 < 0 then CountMonths2 := 0;
                    DaysDefaulted := ROUND(CountMonths2 * 30, 1, '>');
                    Loans.CalcFields("Last Principal Pay Date");
                    if Loans."Repayment Frequency" = Loans."repayment frequency"::Yearly then
                        if Loans."Last Principal Pay Date" <> 0D then
                            DaysDefaulted := AsAt - Loans."Last Principal Pay Date";
                end;

            end;

            trigger OnPreDataItem()
            begin
                CurrReport.CreateTotals("0Month", "1Month", "2Month", "3Month", Over3Month);
                GrandTotal := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("As At"; AsAt)
                {
                    ApplicationArea = All;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        "1Month": Decimal;
        "2Month": Decimal;
        "3Month": Decimal;
        Over3Month: Decimal;
        ShowLoan: Boolean;
        AsAt: Date;
        LastDueDate: Date;
        DFormula: DateFormula;
        "0MonthC": Integer;
        "1MonthC": Integer;
        "2MonthC": Integer;
        "3MonthC": Integer;
        Over3MonthC: Integer;
        NoLoans: Integer;
        PhoneNo: Text[30];
        Cust: Record Customer;
        "StaffNo.": Text[30];
        Deposits: Decimal;
        GrandTotal: Decimal;
        "0Month": Decimal;
        LoanProduct: Record "Account Closure Line";
        FirstMonthDate: Date;
        EndMonthDate: Date;
        Loans_Aging_Analysis__SASRA_CaptionLbl: label 'Loans Aging Analysis (SASRA)';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        Loan_TypeCaptionLbl: label 'Loan Type';
        Staff_No_CaptionLbl: label 'Staff No.';
        Oustanding_BalanceCaptionLbl: label 'Oustanding Balance';
        PerformingCaptionLbl: label 'Performing';
        V1___30_Days_CaptionLbl: label '(1 - 30 Days)';
        V0_Days_CaptionLbl: label '(0 Days)';
        WatchCaptionLbl: label 'Watch';
        V31___180_Days_CaptionLbl: label '(31 - 180 Days)';
        SubstandardCaptionLbl: label 'Substandard';
        V181___360_Days_CaptionLbl: label '(181 - 360 Days)';
        DoubtfulCaptionLbl: label 'Doubtful';
        Over_360_DaysCaptionLbl: label 'Over 360 Days';
        LossCaptionLbl: label 'Loss';
        TotalsCaptionLbl: label 'Totals';
        CountCaptionLbl: label 'Count';
        Grand_TotalCaptionLbl: label 'Grand Total';
        LossDate: Date;
        CountDays: Integer;
        "Amount Paid": Decimal;
        ExpectedRepayment: Decimal;
        DefaultedAmount: Decimal;
        HREmployees: Record "HR Employees";
        RelationManager: Text;
        DaysArrears: Integer;
        ProductFac: Record "Product Factory";
        DateDiff: Decimal;
        PastInstallments: Decimal;
        ExpectedPayments: Decimal;
        ActualPay: Decimal;
        DefaultedInstallments: Decimal;
        Defaultedamounts: Decimal;
        Members: Record Members;
        ExpectedPaid: Decimal;
        ExpectedBal: Decimal;
        InstallmentsPaid: Integer;
        CreditLedgerEntry: Record "Credit Ledger Entry";
        PrinciplePaid: Decimal;
        InterestPaid: Decimal;
        AmtPaid: Decimal;
        RSchedule: Record "Loan Repayment Schedule";
        AmtDefaulted: Decimal;
        CountMonths2: Integer;
        DaysDefaulted: Integer;
}
