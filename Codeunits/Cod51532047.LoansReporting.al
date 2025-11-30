codeunit 51532107 LoansReporting
{


    PROCEDURE GetDaysDefaulted(LoanNo: Code[20]; AsAt: Date): Integer;
    VAR
        Rshed: Record "Loan Repayment Schedule";
        Loans: Record Loans;
        DaysDefaulted: Integer;
        LoanBal: Decimal;
        DefaultDate: Date;
        PeriodType: Option Date,Month,Quarter,Week,Year;
        PrincPaid: Decimal;
        PrincDef: Decimal;
        IntDef: Decimal;
        Arrears: Decimal;
        RSchedule: Record "Loan Repayment Schedule";
    BEGIN
        Loans.GET(LoanNo);
        Loans.CALCFIELDS("Outstanding Balance", "Outstanding Interest", "Interest Paid");
        PrincPaid := Loans."Approved Amount" - Loans."Outstanding Balance";

        RSchedule."Monthly Interest" := 0;
        RSchedule.RESET;
        RSchedule.SETRANGE("Loan No.", LoanNo);
        RSchedule.SETFILTER("Repayment Date", '..%1', AsAt);
        IF RSchedule.FIND('-') THEN BEGIN
            RSchedule.CALCSUMS(RSchedule."Principal Repayment", RSchedule."Monthly Interest");


            PrincDef := RSchedule."Principal Repayment" - PrincPaid;


            IntDef := RSchedule."Monthly Interest" - Loans."Interest Paid";
        END;

        Arrears := PrincDef + IntDef;
        IF Arrears <= 0 THEN
            EXIT(0);

        Loans.RESET;
        Loans.SETRANGE("Loan No.", LoanNo);
        Loans.SETFILTER("Date Filter", '..%1', AsAt);
        IF Loans.FIND('-') THEN BEGIN
            Loans.CALCFIELDS("Outstanding Balance", "Outstanding Interest");
            Rshed.RESET;
            Rshed.SETRANGE("Loan No.", LoanNo);
            Rshed.SETFILTER("Repayment Date", '..%1', AsAt);
            IF Rshed.FIND('-') THEN BEGIN
                LoanBal := Rshed."Loan Amount";
                //Rshed.CALCSUMS("Principal Repayment");
                DefaultDate := Rshed."Repayment Date";
                REPEAT
                    Rshed.NEXT;
                    LoanBal -= Rshed."Principal Repayment";
                    IF LoanBal >= Loans."Outstanding Balance" THEN
                        DefaultDate := Rshed."Repayment Date";
                    IF DefaultDate = 0D THEN
                        DefaultDate := Rshed."Repayment Date";

                UNTIL LoanBal <= Loans."Outstanding Balance";
            END;//end of Rsched
                //end of loans
        END;
        //FELIX 13/2/2024
        IF (Loans."Outstanding Interest" = 0) AND (PrincDef = 0) THEN
            DefaultDate := 0D;
        IF DefaultDate <> 0D THEN
            EXIT(GetDifferenceBetweenDates(DefaultDate, AsAt, PeriodType::Date))
        ELSE
            EXIT(0);
    END;

    LOCAL PROCEDURE GetDifferenceBetweenDates(FromDate: Date; ToDate: Date; PeriodType: Option Date,Month,Quarter,Week,Year): Integer;
    VAR
        Calendar: Record Date;
        Cnt: Integer;
    BEGIN
        Cnt := 0;
        Calendar.RESET;
        Calendar.SETRANGE("Period Type", PeriodType);
        Calendar.SETRANGE("Period Start", FromDate, ToDate);
        //Calendar.SETRANGE("Period End",ToDate);
        IF Calendar.FINDSET THEN BEGIN
            Cnt := Calendar.COUNT;
            EXIT(Calendar.COUNT)
        END ELSE
            EXIT(ToDate - FromDate)
    END;

    PROCEDURE GetMonthsDefaulted(LoanNo: Code[20]; AsAt: Date): Integer;
    VAR
        Rshed: Record "Loan Repayment Schedule";
        Loans: Record Loans;
        DaysDefaulted: Integer;
        LoanBal: Decimal;
        DefaultDate: Date;
        PeriodType: Option Date,Month,Quarter,Week,Year;
        MonthsCount: Integer;
    BEGIN
        MonthsCount := 0;
        Loans.RESET;
        Loans.SETRANGE("Loan No.", LoanNo);
        Loans.SETFILTER("Date Filter", '..%1', AsAt);
        IF Loans.FIND('-') THEN BEGIN
            Loans.CALCFIELDS("Outstanding Balance", "Outstanding Interest");
            Rshed.RESET;
            Rshed.SETRANGE("Loan No.", LoanNo);
            Rshed.SETFILTER("Repayment Date", '..%1', AsAt);
            IF Rshed.FIND('-') THEN BEGIN
                LoanBal := Rshed."Loan Amount";
                REPEAT
                    LoanBal -= Rshed."Principal Repayment";
                    Rshed.NEXT;
                    IF LoanBal > Loans."Outstanding Balance" THEN
                        DefaultDate := Rshed."Repayment Date";
                    IF DefaultDate = 0D THEN
                        DefaultDate := Rshed."Repayment Date";
                UNTIL LoanBal < Loans."Outstanding Balance";
            END;//end of Rsched
                //end of loans


        END;

        //get actualmonths
        IF DefaultDate <> 0D THEN BEGIN
            REPEAT
                MonthsCount += 1;
            UNTIL AsAt <= CALCDATE(STRSUBSTNO('%1M', MonthsCount), DefaultDate);
            EXIT(MonthsCount - 1);
        END
        ELSE
            EXIT(0)
    END;

    procedure GetAmountInArrears(Loanno: Code[20]; AsAt: Date) Arrears: Decimal
    var
        Rschedule: Record "Loan Repayment Schedule";
        Loans: Record Loans;
    begin

        if Loans.Get(Loanno) then begin
            Loans.SetFilter("Date Filter", '..%1', AsAt);
            Loans.CalcFields("Outstanding Balance", "Outstanding Interest");
            Rschedule.Reset();
            Rschedule.SetRange("Repayment Date", 0D, AsAt);
            Rschedule.SetRange("Loan No.", Loanno);
            if Rschedule.FindSet(false) then begin
                Rschedule.CalcSums("Principal Repayment");
                if Loans."Approved Amount" > Loans."Outstanding Balance" then
                    Arrears := Rschedule."Principal Repayment" - (Loans."Approved Amount" - Loans."Outstanding Balance")
                else
                    Arrears := Rschedule."Principal Repayment" - (Loans."Approved Amount");
                if Arrears < 0 then Arrears := 0;
            end;
        end;
    end;

}
