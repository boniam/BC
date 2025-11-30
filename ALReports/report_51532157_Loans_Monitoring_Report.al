#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532157 "Loans Monitoring Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loans Monitoring Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans; Loans)
        {
            DataItemTableView = sorting("Loan No.") order(ascending) where(Posted = const(true), Status = const(Approved), "Outstanding Balance" = filter(> 0), "Expected Date of Completion" = filter(<> ''));
            RequestFilterFields = "Loan No.", "Member No.", "Loan Product Type";
            column(ReportForNavId_1; 1)
            {
            }
            column(LoanNo_Loans; Loans."Loan No.")
            {
            }
            column(MemberNo_Loans; Loans."Member No.")
            {
            }
            column(ApprovedAmount_Loans; Loans."Approved Amount")
            {
            }
            column(MemberName_Loans; Loans."Member Name")
            {
            }
            column(DisbursementDate_Loans; Loans."Disbursement Date")
            {
            }
            column(OutstandingBalance_Loans; Loans."Outstanding Balance")
            {
            }
            column(OutstandingInterest_Loans; Loans."Outstanding Interest")
            {
            }
            column(OutstandingBills_Loans; Abs(Loans."Outstanding Bills"))
            {
            }
            column(InstallmentPeriod_Loans; Loans."Installment Period")
            {
            }
            column(AmttoHavePaid; AmttoHavePaid)
            {
            }
            column(ExpectedDateofCompletion_Loans; Loans."Expected Date of Completion")
            {
            }
            column(LoansCategorySASRA_Loans; Loans."Loans Category-SASRA")
            {
            }
            column(Int; Int)
            {
            }
            column(DaysArrears; DaysArrears)
            {
            }
            column(Arrears; Arrears)
            {
            }
            column(PhoneNo; PhoneNo)
            {
            }
            column(Daysoverdue; Daysoverdue)
            {
            }
            column(TotalLoan; TotalLoan)
            {
            }
            column(OutBills; OutBills)
            {
            }
            column(Installments_Loans; Loans.Installments)
            {
            }

            trigger OnAfterGetRecord()
            begin
                DateDiff := 0;
                DaysArrears := 0;
                Int := 0;
                AmttoHavePaid := 0;
                Arrears := 0;
                OutBills := 0;


                if AsAt = 0D then AsAt := Today;

                Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");

                LoanRepaymentSchedule.Reset;
                LoanRepaymentSchedule.SetRange(LoanRepaymentSchedule."Loan No.", Loans."Loan No.");
                LoanRepaymentSchedule.SetFilter(LoanRepaymentSchedule."Repayment Date", '..%1', AsAt);
                if LoanRepaymentSchedule.Find('-') then begin
                    LoanRepaymentSchedule.CalcSums("Principal Repayment");
                    //AmttoHavePaid:= LoanRepaymentSchedule."Principal Repayment";
                    InstallmentElapsed := LoanRepaymentSchedule.Count;
                end;

                LoanRepaymentSchedule.Reset;
                LoanRepaymentSchedule.SetRange(LoanRepaymentSchedule."Loan No.", Loans."Loan No.");
                if LoanRepaymentSchedule.FindFirst then begin
                    Int := LoanRepaymentSchedule."Monthly Interest";
                end;

                if Loans."Repayment Frequency" = Loans."repayment frequency"::Weekly then
                    Loans.Installments := 3
                else
                    Loans.Installments := Loans.Installments;

                TotalLoan := Loans."Approved Amount" + Int;
                AmttoHavePaid := (TotalLoan / Loans.Installments) * InstallmentElapsed;
                Daysoverdue := AsAt - Loans."Expected Date of Completion";
                OutBills := Loans."Outstanding Balance" + Loans."Outstanding Interest";
                Arrears := TotalLoan - (AmttoHavePaid + OutBills);

                if Daysoverdue < 0 then Daysoverdue := 0;

                /*IF Loans."Disbursement Date"<>0D THEN DateDiff:=AsAt-Loans."Disbursement Date";
                ProductFac.GET(Loans."Loan Product Type");
                IF ProductFac."Annual Loan"=TRUE THEN BEGIN
                  DaysArrears:={DateDiff-360//}ROUND(((DateDiff-360)),1,'<')
                  END ELSE
                  IF ProductFac."Annual Loan"=FALSE THEN BEGIN
                    IF Loans.Repayment<>0 THEN BEGIN
                      PastInstallments:=ROUND((Loans."Outstanding Bills")/(Loans.Repayment*12),1,'>');//ROUND((DateDiff/30),1,'<');
                 END;
                
                 DaysArrears:=ROUND(PastInstallments,1,'>');
                 END;
                
                IF DaysArrears<0 THEN
                  DaysArrears:=0;*/

                //Arrears:= DaysArrears*LoanRepaymentSchedule."Principal Repayment";

                Members.Reset;
                Members.SetRange("No.", Loans."Member No.");
                if Members.Find('-') then begin
                    PhoneNo := Members."Mobile Phone No";
                end;

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(AsAt; AsAt)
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
        LoanRepaymentSchedule: Record "Loan Repayment Schedule";
        AmttoHavePaid: Decimal;
        DaysArrears: Integer;
        ProductFac: Record "Product Factory";
        DateDiff: Decimal;
        AsAt: Date;
        PastInstallments: Decimal;
        Int: Decimal;
        Arrears: Decimal;
        PhoneNo: Text[50];
        Members: Record Members;
        TotalLoan: Decimal;
        InstallmentElapsed: Integer;
        Daysoverdue: Decimal;
        OutBills: Decimal;
}
