#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532250 "SASRA Loan Categorization"
{
    ProcessingOnly = true;
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans; Loans)
        {
            CalcFields = "Outstanding Balance", "Outstanding Interest", "Outstanding Bills";
            DataItemTableView = sorting("Loan No.") where("Disbursement Date" = filter(<> ''), "Outstanding Balance" = filter(> 0));
            RequestFilterFields = "Loan No.", "Date Filter", "Member No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CountMonths := 0;
                OverdueDays := 0;
                Overdueinst := 0;

                //MESSAGE('-');
                /*AnnualLoan:=FALSE;
                LoanRecoveryModes.RESET;
                LoanRecoveryModes.SETRANGE("Loan No.",Loans."Loan No.");
                LoanRecoveryModes.SETRANGE(Code,'PAYOUT');
                IF LoanRecoveryModes.FIND('-') THEN
                  BEGIN
                    AnnualLoan:=TRUE;
                    END;
                
                ProductFac.GET(Loans."Loan Product Type");
                IF ProductFac."Annual Loan"=TRUE THEN
                AnnualLoan:=TRUE;
                 CountMonths:=0;
                
                IF Loans.Repayment<>0 THEN BEGIN
                
                IF Loans."Loan Span"=Loans."Loan Span"::"Long Term" THEN BEGIN
                  IF AnnualLoan=FALSE THEN BEGIN
                  CountMonths:=ROUND((Loans."Outstanding Bills")/(Loans.Repayment),1,'>');
                  IF CountMonths<1 THEN
                  CountMonths:=1;
                  END ELSE BEGIN
                    CountMonths:=ROUND((Loans."Outstanding Bills")/(Loans.Repayment*12),1,'>');
                  IF CountMonths<1 THEN
                  CountMonths:=1;
                  END;
                END ELSE BEGIN
                 // CountMonths:=ROUND((Loans."Outstanding Bills")/(Loans.Repayment),1,'>');
                 // IF CountMonths<1 THEN
                 // CountMonths:=1;
                  IF AnnualLoan=FALSE THEN BEGIN
                  CountMonths:=ROUND((Loans."Outstanding Bills")/(Loans.Repayment),1,'>');
                  IF CountMonths<1 THEN
                  CountMonths:=1;
                  END ELSE BEGIN
                    CountMonths:=ROUND((Loans."Outstanding Bills")/(Loans.Repayment*12),1,'>');
                  IF CountMonths<1 THEN
                  CountMonths:=1;
                  END;
                END;
                
                //MESSAGE('Bills %1 Int %2 Rep %3 Months %4',Loans."Outstanding Bills",Loans."Outstanding Interest",Loans.Repayment,CountMonths);
                
                CASE CountMonths OF
                1:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Perfoming;
                2:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Watch;
                3:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Watch;
                4:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Substandard;
                5:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Substandard;
                6:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Substandard;
                7:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Doubtful;
                8:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Doubtful;
                9:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Doubtful;
                10:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Doubtful;
                11:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Doubtful;
                12:
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Doubtful;
                ELSE
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Loss
                END
                END ELSE
                Loans."Loans Category-SASRA":=Loans."Loans Category-SASRA"::Loss;
                Counter:=Counter+1;
                
                
                ProgressWindow.UPDATE(1,Counter);
                SASRACategory.INIT;
                SASRACategory."Loan No.":=Loans."Loan No.";
                SASRACategory."Loans Category-SASRA":=Loans."Loans Category-SASRA";
                SASRACategory.INSERT;
                */
                ProductFac.Get(Loans."Loan Product Type");
                if Loans.Installments <= 0 then Loans.Installments := ProductFac."Ordinary Default Intallments";
                InstPeriod := '';
                InstPeriod := Format(Loans.Installments) + 'M';
                //MESSAGE(FORMAT(CALCDATE(InstPeriod,Loans."Disbursement Date")));
                if CalcDate(InstPeriod, Loans."Disbursement Date") < AsAt then
                    OverdueDays := AsAt - (CalcDate(InstPeriod, Loans."Disbursement Date"));
                //MESSAGE('overdue datys %1',OverdueDays);
                Overdueinst := ROUND((OverdueDays / 30), 1, '>');

                if Loans.Repayment <= 0 then begin
                    if Loans.Installments <> 0 then
                        Loans.Repayment := Loans."Approved Amount" / Loans.Installments else
                        Loans.Repayment := Loans."Approved Amount" / ProductFac."Ordinary Default Intallments";
                end;
                Loans.CalcFields("Outstanding Balance", "Outstanding Interest");
                CountMonths := 0;
                DateDiff := 0;
                PastInstallments := 0;
                ExpectedPayments := 0;
                ActualPay := 0;
                DefaultedInstallments := 0;
                Defaultedamounts := 0;

                if Loans."Outstanding Balance" > 0 then begin
                    if Loans."Disbursement Date" <> 0D then DateDiff := AsAt - Loans."Disbursement Date";

                    ProductFac.Get(Loans."Loan Product Type");
                    /*IF ProductFac."Annual Loan"=TRUE THEN
                      PastInstallments:=ROUND(((DateDiff)/30),1,'<')
                      ELSE*/
                    if Loans.Repayment <> 0 then begin
                        PastInstallments := ROUND((Loans."Outstanding Bills") / (Loans.Repayment), 1, '>');//ROUND((DateDiff/30),1,'<');
                    end;
                    PastInstallments := PastInstallments - 1;

                    //IF ProductFac."Annual Loan"=TRUE THEN
                    //PastInstallments:=PastInstallments-12;
                    /*
                    IF PastInstallments<0 THEN PastInstallments:=1
                    ELSE PastInstallments:=PastInstallments;

                    ExpectedPayments:=PastInstallments*Loans."Loan Principle Repayment";

                    ActualPay:=Loans."Approved Amount"-Loans."Outstanding Balance";
                    Defaultedamounts:=ExpectedPayments-ActualPay;

                    IF Loans."Loan Principle Repayment"=0 THEN DefaultedInstallments:=(Defaultedamounts/1)
                    ELSE DefaultedInstallments:=Defaultedamounts/Loans."Loan Principle Repayment";
                    */

                    //IF Loans.Repayment<>0 THEN BEGIN
                    //IF AnnualLoan=TRUE THEN BEGIN
                    //  IF DateDiff<=360 THEN CountMonths:=1
                    //  END ELSE IF DateDiff<=390 THEN CountMonths:=2
                    //  END ELSE IF DateDiff<=540 THEN CountMonths:=4
                    //  END ELSE IF DateDiff=<720 THEN CountMonths:=7
                    //  END ELSE IF DateDiff>720 THEN CountMonths:=13
                    //  END;
                    //MESSAGE(FORMAT(PastInstallments));
                    //IF OverdueDays>0 THEN ProductFac."Annual Loan":=FALSE;
                    Divisor := 0;
                    YearlyPay := 0;
                    ExceededBills := 0;
                    Divisor := ROUND((Loans.Installments / 12), 1, '>');
                    YearlyPay := Loans."Approved Amount" / Divisor;
                    ExceededBills := Loans."Outstanding Bills" - YearlyPay;
                    ExceedeiNst := ROUND((ExceededBills / Loans.Repayment), 1, '>');
                    if ExceedeiNst < 0 then ExceedeiNst := 0;
                    //MESSAGE(FORMAT(ExceedeiNst));


                    Overdueinst := Overdueinst + ExceedeiNst;
                    CountMonths := ROUND(PastInstallments, 1, '>') + Overdueinst;
                    if CountMonths <= 0 then CountMonths := 1;
                    //MESSAGE(FORMAT(CountMonths));
                    //MESSAGE(FORMAT(Overdueinst));
                    if Loans."Outstanding Balance" < 0.1 then CountMonths := 1;
                    ProductFac.Get(Loans."Loan Product Type");
                    if OverdueDays > 0 then begin
                        if ProductFac."Annual Loan" = true then begin
                            ProductFac."Annual Loan" := false;
                            CountMonths := CountMonths - 12;
                            if CountMonths < Overdueinst then CountMonths := Overdueinst;
                            //MESSAGE(FORMAT(CountMonths));
                        end;
                    end;

                    if ProductFac."Annual Loan" = true and (Loans.Installments = 12) then begin
                        CountMonths := ROUND((Today - Loans."Expected Date of Completion") / 30, 1, '>');
                        if CountMonths < 0 then CountMonths := 1;
                    end;

                    if ProductFac."Annual Loan" = false then begin
                        case CountMonths of
                            1:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                            2:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Watch;
                            3:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Watch;
                            4:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                            5:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                            6:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                            7:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                            8:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                            9:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                            10:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                            11:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                            12:
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                            else
                                Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Loss;
                        end;
                    end else
                        if ProductFac."Annual Loan" = true then begin
                            case CountMonths of
                                1:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                2:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                3:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                4:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                5:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                6:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                7:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                8:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                9:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                10:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                11:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                12:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;
                                13:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Watch;
                                14:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                                15:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                                16:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                                17:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                                18:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Substandard;
                                19:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                                20:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                                21:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                                22:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                                23:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                                24:
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Doubtful;
                                else
                                    Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Loss;
                            end;
                        end;



                    Counter := Counter + 1;
                end;
                if Loans."Outstanding Balance" <= 0 then Loans."Loans Category-SASRA" := Loans."loans category-sasra"::Perfoming;

                ProgressWindow.Update(1, Counter);

                SASRACategory.Init;
                SASRACategory."Loan No." := Loans."Loan No.";
                SASRACategory."Loans Category-SASRA" := Loans."Loans Category-SASRA";
                SASRACategory.Insert;

            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.Close;
                Message('Done!!!');
            end;

            trigger OnPreDataItem()
            begin
                if AsAt = 0D then AsAt := Today;

                Counter := 0;

                SASRACategory.DeleteAll;
                ProgressWindow.Open('Processing Loan No. #1#######');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(PostingDate; PostingDate)
                {
                    ApplicationArea = All;
                    Caption = 'Posting Date';
                    Visible = false;
                }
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
        SaccoAcc: Record "Credit Accounts";
        AvailableBal: Decimal;
        SavAcc: Code[20];
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        DActivity: Code[10];
        PostingDate: Date;
        ProdF: Record "Account Closure Line";
        GenSetup: Record "Credit Nos. Series";
        BillAmount: Decimal;
        InterestAmount: Decimal;
        CountMonths: Integer;
        ProgressWindow: Dialog;
        Counter: Integer;
        SASRACategory: Record "SASRA Categorization";
        ProductFac: Record "Product Factory";
        AnnualLoan: Boolean;
        LoanRecoveryModes: Record "Loan Recovery Modes";
        DateFilter: Text;
        DateDiff: Decimal;
        PastInstallments: Decimal;
        ExpectedPayments: Decimal;
        ActualPay: Decimal;
        DefaultedInstallments: Decimal;
        Defaultedamounts: Decimal;
        AsAt: Date;
        OverdueDays: Decimal;
        InstPeriod: Text;
        Overdueinst: Decimal;
        Divisor: Decimal;
        YearlyPay: Decimal;
        ExceededBills: Decimal;
        ExceedeiNst: Decimal;
}
