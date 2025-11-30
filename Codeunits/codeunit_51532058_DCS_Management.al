#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532058 "DCS Management"
{

    trigger OnRun()
    begin
    end;


    procedure validatemember(AccountNo: Code[20]): Decimal
    var
        MembRec: Record Members;
    begin
        if not MembRec.Get(AccountNo) then
            Error('The Account Does Not Exist');
    end;


    procedure setParameterScore(AccountNo: Code[20]; ProductCode: Code[20]; Source: Boolean; SourceNo: Code[20]; SourceAmount: Decimal) Amount: Decimal
    var
        MembRec: Record Members;
        ProductMatrix: Record "DCS Parameter Matrix";
        LoanRec: Record Loans;
        MemberTrans: Record "DCS Member Transaction";
        LoanProduct: Record "Product Factory";
        MaxLoanAllowable: Decimal;
        ParamScore: Decimal;
        FormulaText: Text;
        OutPut: Text;
        LoanSummary: Record "DCS Loan Summary";
        CalculatedSuccess: Decimal;
        CalculatedFail: Decimal;
        SalaryChannelled: Boolean;
        GuaranteedAmt: Decimal;
        NoofGuarantor: Integer;
        TotalLoanBalance: Decimal;
        TotalLoanTopup: Decimal;
        TotalLoanRepay: Decimal;
        OverAmount: Decimal;
        OtherSalCommitt: Decimal;
        TaxationPloughBack: Decimal;
        AdjustedNetPay: Decimal;
        InterestPayable: Decimal;
    begin
        validatemember(AccountNo);
        Amount := 0;

        if MemberTrans.Get(AccountNo) then begin
            MemberTrans.CalcFields(MemberTrans."Expected Loan Repayment", MemberTrans."Total Loan Repayments");
            ProductMatrix.Reset;
            ProductMatrix.SetView('SORTING(Application Priority) ORDER(Ascending) WHERE(Loan Product Code=CONST(' + ProductCode + '))');
            if ProductMatrix.Find('-') then begin
                repeat
                    ParamScore := 0;
                    CalculatedSuccess := 0;
                    CalculatedFail := 0;
                    OutPut := '';

                    //Amount:=0;
                    //CMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFFCMFF
                    if ProductMatrix."Computation Method" = ProductMatrix."computation method"::"Formula Factor" then begin
                        // ERROR('K');
                        FormulaText := FormulaBuilder(ProductMatrix."Parameter Code", ProductMatrix.Formula, AccountNo, ProductCode, Amount, SourceNo, SourceAmount);
                        if (FormulaText <> '') or (FormulaText <> '0') then
                            ParamScore := FormulaResult(FormulaText);
                        ParamScore := ROUND(ParamScore, 0.01);
                        Amount := Amount + ParamScore;
                        //ERROR(FORMAT(ParamScore));
                    end;
                    //END ELSE BEGIN //end Formula

                    //ooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooOTHERS
                    //Based on
                    case ProductMatrix."Parameter Base" of
                        //oooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooopen
                        ProductMatrix."parameter base"::Open:
                            begin
                                //Computed As
                                case ProductMatrix."Contributes To Score As" of
                                    ProductMatrix."contributes to score as"::Terminate:
                                        if MemberTrans.Defaulter = true then begin
                                            Error(ProductMatrix."Failure Response");
                                            OutPut := ProductMatrix."Failure Response";
                                            ParamScore := 0
                                        end else
                                            ParamScore := 1;

                                    ProductMatrix."contributes to score as"::Ceiling:
                                        begin
                                            if ParamScore >= ProductMatrix.Factor then begin
                                                CalculatedSuccess := ParamScore;
                                            end else begin
                                                CalculatedSuccess := ParamScore;
                                                Amount := 0;
                                            end;
                                        end;//end Ceiling Option
                                    ProductMatrix."contributes to score as"::"Formula Factor":
                                        begin
                                            if ParamScore >= ProductMatrix.Factor then begin
                                                CalculatedSuccess := ParamScore;
                                            end else begin
                                                CalculatedSuccess := ParamScore;
                                                if LoanProduct.Get(ProductCode) then
                                                    OverAmount := Abs(ParamScore) * LoanProduct."Ordinary Default Intallments";
                                                Amount := Amount + CompIntReceivable(Amount, ProductCode) + (OverAmount - CompIntReceivable(OverAmount, ProductCode));
                                            end;
                                        end;//end Formula Factor Option
                                end;//end COMPUTATION case
                            end;//end BASE CASE: Open

                        //sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssSHARECAPITAL
                        ProductMatrix."parameter base"::"Share Capital":
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Multiplier:
                                        begin
                                            ParamScore := MemberTrans."Share Capital" * ProductMatrix.Factor;
                                            Amount := Amount + ParamScore;
                                        end;
                                end;//end COMPUTATION case
                            end;//end BASE CASE: Share Capital

                        //ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddDEPOSIT CONTRIBUTION
                        ProductMatrix."parameter base"::Deposits:
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::"Formula Factor":
                                        begin
                                            ParamScore := ParamScore;
                                            CalculatedSuccess := MemberTrans."Deposits Contribution";
                                            Amount := Amount + ParamScore;
                                            //MESSAGE('Dep %1 Param score %2 Amt %3',MemberTrans."Deposits Contribution",ParamScore, Amount);
                                        end;
                                    ProductMatrix."contributes to score as"::Multiplier:
                                        begin
                                            ParamScore := MemberTrans."Deposits Contribution" * ProductMatrix.Factor;
                                            Amount := Amount + ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Frequency:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                //  ProductMatrix."parameter base unit"::"Transaction date": begin
                                                //   if (Today-MemberTrans."Last Deposit Date")<ProductMatrix.Factor then
                                                //    ParamScore:=ProductMatrix."Success Default Value"
                                                //   else
                                                //    ParamScore:=0;
                                                //   end;//end Transaction date
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    ParamScore := MemberTrans."Deposits Contribution";
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end;//end Frequency
                                    ProductMatrix."contributes to score as"::Range:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", (Today - MemberTrans."Last Deposit Date"));
                                                ProductMatrix."parameter base unit"::Value:
                                                    ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", MemberTrans."Deposits Contribution");
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end; //end Range
                                    ProductMatrix."contributes to score as"::Ceiling:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", (Today - MemberTrans."Last Deposit Date"));
                                                ProductMatrix."parameter base unit"::Value:
                                                    begin
                                                        CalculatedSuccess := MemberTrans."Deposits Contribution";
                                                        if MemberTrans."Deposits Contribution" < 1 then begin
                                                            ParamScore := 0;
                                                            CalculatedFail := 0;
                                                            Amount := 0;
                                                            Error(ProductMatrix."Failure Response");
                                                        end else if (Amount > MemberTrans."Deposits Contribution") and (MemberTrans."Deposits Contribution" > 1) then begin
                                                            ParamScore := MemberTrans."Deposits Contribution";
                                                            Amount := ParamScore;
                                                            Amount := Amount - ParamScore;
                                                        end;
                                                    end;
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end; //end Range OPTION
                                end;//end COMPUTATION case
                            end;//end BASE CASE:Deposits

                        //lrlrlrlrlrlrlrlrlrlrlrlrlrlrrlrlrlrllrlrlrlrlrlrlrlrlrlrlrlrlrlrrlrlrlrllrlrlrlrlrlrlrlrlrlrlrlrlrlrrlrlrlrllrlrlrlrlrLOANREPAYMENT
                        ProductMatrix."parameter base"::Repayment:
                            begin
                                TotalLoanRepay := 0;
                                TotalLoanTopup := 0;
                                TotalLoanBalance := 0;
                                setTotalTopupRepay(ProductCode, AccountNo, SourceNo, TotalLoanTopup, TotalLoanRepay);
                                OtherSalCommitt := setOtherCommit(SourceNo);
                                TaxationPloughBack := setOtherIncome(SourceNo, AccountNo);
                                AdjustedNetPay := MemberTrans."Net Pay" + TotalLoanRepay + OtherSalCommitt + TaxationPloughBack;
                                case ProductMatrix."Contributes To Score As" of
                                    ProductMatrix."contributes to score as"::"Flat Rate":
                                        begin
                                            case ProductMatrix."Parameter Scope" of
                                                ProductMatrix."parameter scope"::"Current Product":
                                                    begin
                                                        if LoanProduct.Get(ProductCode) then
                                                            ParamScore := (Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments";
                                                        CalculatedSuccess := ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Product Specific":
                                                    begin
                                                        if Source = true then
                                                            TotalLoanBalance := CompLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope")
                                                        else
                                                            TotalLoanBalance := CompSummLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope");
                                                        ParamScore := TotalLoanBalance;
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := TotalLoanBalance;
                                                        Amount := Amount - ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Long Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount - ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Short Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount - ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::LoanTopUp:
                                                    begin
                                                        setTotalTopupRepay(ProductCode, AccountNo, SourceNo, TotalLoanTopup, TotalLoanRepay);
                                                        ParamScore := TotalLoanTopup - TotalLoanRepay;
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := TotalLoanTopup;
                                                        // Amount:=Amount-ParamScore;
                                                    end;//end Loan TopUp Option
                                                ProductMatrix."parameter scope"::"Current Application":
                                                    begin
                                                        InterestPayable := CompIntReceivable(SourceAmount, ProductCode);
                                                        if LoanProduct.Get(ProductCode) then
                                                            ParamScore := (SourceAmount + InterestPayable) / LoanProduct."Ordinary Default Intallments";
                                                        CalculatedSuccess := ParamScore;

                                                        // Amount:=Amount-ParamScore;
                                                    end;//end Loan TopUp Option
                                            end;//end Paramater Scope
                                        end;//end Flat Rate
                                    ProductMatrix."contributes to score as"::Sum:
                                        begin
                                            case ProductMatrix."Parameter Scope" of
                                                ProductMatrix."parameter scope"::"Current Product":
                                                    begin
                                                        if LoanProduct.Get(ProductCode) then
                                                            ParamScore := (Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments";
                                                    end;
                                                ProductMatrix."parameter scope"::"Product Specific":
                                                    begin
                                                        if Source = true then
                                                            TotalLoanBalance := CompLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope")
                                                        else
                                                            TotalLoanBalance := CompSummLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope");
                                                        ParamScore := TotalLoanBalance;
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := TotalLoanBalance;
                                                        Amount := Amount + ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Long Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount + ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Short Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount + ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::LoanTopUp:
                                                    begin
                                                        ParamScore := TotalLoanTopup - TotalLoanRepay;
                                                        CalculatedSuccess := ParamScore;
                                                        Amount := Amount + ParamScore;
                                                    end;//end Loan TopUp Option
                                            end;//end Paramater Scope
                                        end;//end Difference
                                    ProductMatrix."contributes to score as"::"Formula Factor":
                                        begin
                                            case ProductMatrix."Parameter Scope" of
                                                ProductMatrix."parameter scope"::General:
                                                    begin
                                                        if ParamScore >= ProductMatrix.Factor then begin
                                                            CalculatedSuccess := ParamScore;
                                                        end else begin
                                                            CalculatedSuccess := ParamScore;
                                                            if OverAmount > 0 then begin
                                                                CalculatedSuccess := OverAmount;
                                                                OverAmount := AdjustedNetPay - 1 / 3 * MemberTrans.Basic;
                                                                if LoanProduct.Get(ProductCode) then
                                                                    //OverAmount:=ABS(ParamScore)*LoanProduct."Ordinary Default Intallments";
                                                                    Amount := OverAmount * LoanProduct."Ordinary Default Intallments";
                                                            end else begin
                                                                CalculatedFail := OverAmount;
                                                                if (AdjustedNetPay - 1 / 3 * MemberTrans.Basic) > 0 then begin
                                                                    //Amount:=(AdjustedNetPay-1/3*MemberTrans.Basic)*LoanProduct."Ordinary Default Intallments";
                                                                    ParamScore := AdjustedNetPay - 1 / 3 * MemberTrans.Basic;
                                                                end else begin
                                                                    ParamScore := 0;
                                                                    Amount := 0;
                                                                end;
                                                            end;
                                                        end;
                                                    end;//end General
                                                ProductMatrix."parameter scope"::"Product Specific":
                                                    begin
                                                        if ParamScore >= ProductMatrix.Factor then begin
                                                            CalculatedSuccess := ParamScore;
                                                        end else begin
                                                            CalculatedSuccess := ParamScore;
                                                            if OverAmount > 0 then begin
                                                                CalculatedSuccess := OverAmount;
                                                                OverAmount := AdjustedNetPay - 1 / 3 * MemberTrans.Basic;
                                                                if LoanProduct.Get(ProductCode) then
                                                                    //OverAmount:=ABS(ParamScore)*LoanProduct."Ordinary Default Intallments";
                                                                    Amount := OverAmount * LoanProduct."Ordinary Default Intallments";
                                                            end else begin
                                                                CalculatedFail := OverAmount;
                                                                if (AdjustedNetPay - 1 / 3 * MemberTrans.Basic) > 0 then begin
                                                                    //Amount:=(AdjustedNetPay-1/3*MemberTrans.Basic)*LoanProduct."Ordinary Default Intallments";
                                                                    ParamScore := AdjustedNetPay - 1 / 3 * MemberTrans.Basic;
                                                                end else begin
                                                                    ParamScore := 0;
                                                                    Amount := 0;
                                                                end;
                                                            end;
                                                        end;
                                                    end;//end General
                                                ProductMatrix."parameter scope"::"Current Product":
                                                    begin
                                                        if ParamScore >= ProductMatrix.Factor then begin
                                                            CalculatedSuccess := ParamScore;
                                                        end else begin
                                                            CalculatedSuccess := ParamScore;
                                                            if OverAmount > 0 then begin
                                                                CalculatedSuccess := OverAmount;
                                                                OverAmount := AdjustedNetPay - 1 / 3 * MemberTrans.Basic;
                                                                if LoanProduct.Get(ProductCode) then
                                                                    //OverAmount:=ABS(ParamScore)*LoanProduct."Ordinary Default Intallments";
                                                                    Amount := OverAmount * LoanProduct."Ordinary Default Intallments";
                                                            end else begin
                                                                CalculatedFail := OverAmount;
                                                                if (AdjustedNetPay - 1 / 3 * MemberTrans.Basic) > 0 then begin
                                                                    //Amount:=(AdjustedNetPay-1/3*MemberTrans.Basic)*LoanProduct."Ordinary Default Intallments";
                                                                    ParamScore := AdjustedNetPay - 1 / 3 * MemberTrans.Basic;
                                                                end else begin
                                                                    ParamScore := 0;
                                                                    Amount := 0;
                                                                end;
                                                            end;
                                                        end;
                                                    end;//end General
                                                        //TODO  ProductMatrix."parameter scope"::"Product Specific": begin
                                                        //    if Source=true then
                                                        //    TotalLoanBalance:=CompLoanBalance(AccountNo,ProductCode,ProductMatrix."Parameter Scope")
                                                        //    else
                                                        //    TotalLoanBalance:=CompSummLoanBalance(AccountNo,ProductCode,ProductMatrix."Parameter Scope");
                                                        //    ParamScore:=TotalLoanBalance;
                                                        //    CalculatedSuccess:=ParamScore;
                                                        //    CalculatedFail:=TotalLoanBalance;
                                                        //    Amount:=Amount+ParamScore;
                                                        // end;
                                                ProductMatrix."parameter scope"::"Long Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount + ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Short Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount + ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::LoanTopUp:
                                                    begin
                                                        ParamScore := TotalLoanTopup - TotalLoanRepay;
                                                        CalculatedSuccess := ParamScore;
                                                        Amount := Amount + ParamScore;
                                                    end;//end Loan TopUp Option
                                                ProductMatrix."parameter scope"::"Current Application":
                                                    begin
                                                        if ParamScore > ProductMatrix.Factor then
                                                            Amount := SourceAmount;
                                                    end;//end Loan TopUp Option
                                            end;//end Paramater Scope
                                        end;
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Terminate:
                                        begin
                                            if MemberTrans."Total Loan Repayments" < MemberTrans."Expected Loan Repayment" then begin
                                                ParamScore := 0;
                                                Error(ProductMatrix."Failure Response");
                                                CalculatedFail := MemberTrans."Total Loan Repayments" - MemberTrans."Expected Loan Repayment"
                                            end else begin
                                                ParamScore := ProductMatrix."Success Default Value";
                                                CalculatedSuccess := MemberTrans."Total Loan Repayments" - MemberTrans."Expected Loan Repayment";
                                            end;
                                            Amount := Amount + ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Multiplier:
                                        begin
                                            ParamScore := MemberTrans."Deposits Contribution" * ProductMatrix.Factor;
                                            Amount := Amount - ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Difference:
                                        begin
                                            setTotalTopupRepay(ProductCode, AccountNo, SourceNo, TotalLoanTopup, TotalLoanRepay);
                                            ParamScore := TotalLoanRepay;
                                            Amount := Amount + ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Frequency:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                // ProductMatrix."parameter base unit"::"Transaction date": begin
                                                // if (Today-MemberTrans."Last Deposit Date")<ProductMatrix.Factor then
                                                //   ParamScore:=ProductMatrix."Success Default Value"
                                                // else
                                                //   ParamScore:=0;
                                                // end;//end Transaction date
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    ParamScore := MemberTrans."Deposits Contribution";
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end;//end Frequency
                                    ProductMatrix."contributes to score as"::Probability:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                //DOUBLE ProductMatrix."parameter base unit"::"Transaction date": begin
                                                // if (Today-MemberTrans."Last Deposit Date")<ProductMatrix.Factor then
                                                //   ParamScore:=ProductMatrix."Success Default Value"
                                                // else
                                                //   ParamScore:=0;
                                                // end;//end Transaction date
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    ParamScore := MemberTrans."Deposits Contribution";
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end;//end probability
                                    ProductMatrix."contributes to score as"::Floor:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    begin
                                                        if (Today - MemberTrans."Last Deposit Date") < ProductMatrix.Factor then
                                                            ParamScore := ProductMatrix."Success Default Value"
                                                        else
                                                            ParamScore := 0;
                                                    end;//end Transaction date
                                                        //IF ProductMatrix."Parameter Base Unit"::Value:begin
                                                        //ParamScore:=MemberTrans."Deposits Contribution";
                                                        //END;
                                            end;//end UNIT Case
                                                //Floor**********
                                            Message('Amt %1 %2', Amount, ParamScore);
                                            if Amount > ParamScore then
                                                Amount := ParamScore
                                            else
                                                Amount := Amount;
                                            //Floor**********
                                        end;//end Floor
                                    ProductMatrix."contributes to score as"::Range:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", (Today - MemberTrans."Last Deposit Date"));
                                                ProductMatrix."parameter base unit"::Value:
                                                    ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", MemberTrans."Deposits Contribution");
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end; //end Range
                                end;//end COMPUTATION case
                            end; //end REPAYMENT case

                        //bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbBASIC SALARY
                        ProductMatrix."parameter base"::"Basic Salary":
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::"Flat Rate":
                                        begin
                                            ParamScore := MemberTrans.Basic;
                                            CalculatedSuccess := MemberTrans.Basic;
                                            //Amount:=Amount+ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Ceiling:
                                        begin
                                            if LoanProduct.Get(ProductCode) then
                                                if (Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments" > MemberTrans.Basic * ProductMatrix.Factor then begin
                                                    OutPut := Format((Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments") + ' Exceeds ' + Format(ProductMatrix.Factor) + ' of the Basic Pay ' + Format(MemberTrans.Basic);
                                                    ParamScore := 0;
                                                    Amount := MemberTrans.Basic * ProductMatrix.Factor * LoanProduct."Ordinary Default Intallments";
                                                end else
                                                    ParamScore := MemberTrans.Basic * ProductMatrix.Factor;
                                        end;
                                end;//end COMPUATION case
                            end;//end BASE CASE: Basic Salary

                        //TRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTRTransaction
                        ProductMatrix."parameter base"::"Mobile Transactions":
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Range:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", (Today - MemberTrans."MSACCO Last Trans Date"));
                                                ProductMatrix."parameter base unit"::Value:
                                                    ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", MemberTrans."MSACCO Trans Ferquency");
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end;
                                end;//end COMPUTATION Case
                            end;//end BASE CASE: Mobile Transactions

                        //nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnNET SALARY
                        ProductMatrix."parameter base"::"Net Salary":
                            begin
                                TotalLoanRepay := 0;
                                TotalLoanTopup := 0;
                                OtherSalCommitt := setOtherCommit(SourceNo);
                                TaxationPloughBack := setOtherIncome(SourceNo, AccountNo);
                                AdjustedNetPay := MemberTrans."Net Pay" + TotalLoanRepay + OtherSalCommitt + TaxationPloughBack;
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::"Flat Rate":
                                        begin
                                            ParamScore := AdjustedNetPay;
                                            CalculatedSuccess := AdjustedNetPay;
                                            //Amount:=Amount+ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Multiplier:
                                        begin
                                            ParamScore := (AdjustedNetPay) * ProductMatrix.Factor;
                                            Amount := Amount + ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Terminate:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    begin
                                                        if setSalaryChannel(AccountNo) = true then begin
                                                            CalculatedSuccess := 1;
                                                            ParamScore := 0;
                                                        end else begin
                                                            Error(ProductMatrix."Failure Response");
                                                        end;
                                                        Amount := Amount + ParamScore;
                                                    end;
                                            end;
                                        end;
                                    ProductMatrix."contributes to score as"::Ceiling:
                                        begin
                                            if LoanProduct.Get(ProductCode) then
                                                if (Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments" > (AdjustedNetPay) * ProductMatrix.Factor then begin
                                                    OutPut := Format((Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments") + ' Exceeds ' + Format(ProductMatrix.Factor) + ' of the Net Pay ' + Format((AdjustedNetPay));
                                                    ParamScore := (AdjustedNetPay) * ProductMatrix.Factor;
                                                    CalculatedSuccess := (AdjustedNetPay);
                                                    Amount := (AdjustedNetPay) * ProductMatrix.Factor * LoanProduct."Ordinary Default Intallments";
                                                end else begin
                                                    ParamScore := (AdjustedNetPay) * ProductMatrix.Factor;
                                                    CalculatedSuccess := (AdjustedNetPay) * ProductMatrix.Factor;
                                                end;
                                        end;

                                    ProductMatrix."contributes to score as"::Frequency:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    begin
                                                        if setSalaryFrequency(AccountNo, ProductMatrix."Date Formula") >= ProductMatrix.Factor then
                                                            ParamScore := ProductMatrix."Success Default Value"
                                                        else
                                                            Error(ProductMatrix."Failure Response");
                                                    end;//end Transaction date
                                                ProductMatrix."parameter base unit"::Value:
                                                    ParamScore := MemberTrans."Deposits Contribution";
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end;//end Frequency
                                end;//end COMPUTATION case
                            end;//end BASE CASE: Net Salary

                        //dojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojdojDATE OF JOIN
                        ProductMatrix."parameter base"::"Date of Join":
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Multiplier:
                                        begin
                                            ParamScore := MemberTrans."Deposits Contribution" * ProductMatrix.Factor;
                                            Amount := Amount + ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Ceiling:
                                        begin
                                            if LoanProduct.Get(ProductCode) then
                                                if (Amount + CompIntReceivable(Amount, ProductCode)) > (AdjustedNetPay) * LoanProduct."Ordinary Default Intallments" then//*LoanProduct."Instalment Period";
                                                    Amount := (AdjustedNetPay) * LoanProduct."Ordinary Default Intallments";
                                            ParamScore := (AdjustedNetPay);
                                        end;
                                    ProductMatrix."contributes to score as"::Range:
                                        begin
                                            case ProductMatrix."Parameter Base Unit" of
                                                ProductMatrix."parameter base unit"::"Transaction date":
                                                    begin
                                                        CalculatedSuccess := Today - MemberTrans."Date of Join";
                                                        ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", (Today - MemberTrans."Date of Join"));
                                                    end;
                                                ProductMatrix."parameter base unit"::Value:
                                                    begin
                                                        CalculatedSuccess := MemberTrans."Deposits Contribution";
                                                        ParamScore := setRangeParameterScore(ProductMatrix."Parameter Code", MemberTrans."Deposits Contribution");
                                                    end;
                                            end;//end UNIT Case
                                            Amount := Amount + ParamScore;
                                        end; //end Range
                                end; //end COMPUTATION case
                            end; //end BASE CASE: Date of Join

                        //llllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllllLOAN HISTORY
                        ProductMatrix."parameter base"::Loans:
                            begin
                                TotalLoanTopup := 0;
                                TotalLoanRepay := 0;
                                TotalLoanBalance := 0;
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Sum:
                                        begin
                                            ParamScore := MemberTrans."Loan Balance";
                                            Amount := Amount - ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::"Flat Rate":
                                        begin
                                            case ProductMatrix."Parameter Scope" of
                                                ProductMatrix."parameter scope"::LoanTopUp:
                                                    begin
                                                        setTotalTopupRepay(ProductCode, AccountNo, SourceNo, TotalLoanTopup, TotalLoanRepay);
                                                        ParamScore := TotalLoanTopup;
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := TotalLoanTopup;
                                                    end;
                                                ProductMatrix."parameter scope"::"Product Specific":
                                                    begin
                                                        if Source = true then
                                                            TotalLoanBalance := CompLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope")
                                                        else
                                                            TotalLoanBalance := CompSummLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope");
                                                        ParamScore := TotalLoanBalance;
                                                    end;
                                            end;
                                        end;
                                    ProductMatrix."contributes to score as"::Difference:
                                        begin
                                            case ProductMatrix."Parameter Scope" of
                                                ProductMatrix."parameter scope"::General:
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount - ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Product Specific":
                                                    begin
                                                        if ProductMatrix."Computation Method" = ProductMatrix."computation method"::"Formula Factor" then begin
                                                            Amount := Amount - ParamScore;
                                                        end else begin
                                                            if Source = true then
                                                                TotalLoanBalance := CompLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope")
                                                            else
                                                                TotalLoanBalance := CompSummLoanBalance(AccountNo, ProductCode, ProductMatrix."Parameter Scope");
                                                            ParamScore := TotalLoanBalance;
                                                            CalculatedSuccess := ParamScore;
                                                            CalculatedFail := TotalLoanBalance;
                                                            Amount := Amount - ParamScore;
                                                        end;
                                                    end;
                                                ProductMatrix."parameter scope"::"Long Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount - ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::"Short Term":
                                                    begin
                                                        ParamScore := MemberTrans."Loan Balance";
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := MemberTrans."Loan Balance";
                                                        Amount := Amount - ParamScore;
                                                    end;
                                                ProductMatrix."parameter scope"::LoanTopUp:
                                                    begin
                                                        setTotalTopupRepay(ProductCode, AccountNo, SourceNo, TotalLoanTopup, TotalLoanRepay);
                                                        ParamScore := TotalLoanTopup - TotalLoanRepay;
                                                        CalculatedSuccess := ParamScore;
                                                        CalculatedFail := TotalLoanTopup;
                                                        Amount := Amount - ParamScore;
                                                    end;//end Loan TopUp Option
                                            end;//end Difference
                                        end;//end Paramater Scope
                                    ProductMatrix."contributes to score as"::Multiplier:
                                        begin
                                            ParamScore := MemberTrans."Share Capital" * ProductMatrix.Factor;
                                            Amount := Amount + ParamScore;
                                        end;
                                end;//end COMPUTATION case
                            end; //end BASE CASE: Loans

                        //lglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglglgLOAN GUARANTEED
                        ProductMatrix."parameter base"::"Loans Guaranteed":
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Difference:
                                        begin
                                            ParamScore := MemberTrans."Loan Balance";
                                            Amount := Amount - ParamScore;
                                        end;
                                    ProductMatrix."contributes to score as"::Multiplier:
                                        begin
                                            ParamScore := MemberTrans."Share Capital" * ProductMatrix.Factor;
                                            Amount := Amount + ParamScore;
                                        end;
                                end;//end COMPUTATION case
                            end;//end BASE CASE: Loans Guaranteed

                        //guguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguguGUARANTORS
                        ProductMatrix."parameter base"::Guarantors:
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Ceiling:
                                        begin
                                            GuaranteedAmt := setGuaranteedAmt(AccountNo, SourceNo);
                                            if GuaranteedAmt >= Amount then
                                                ParamScore := Amount
                                            else
                                                ParamScore := GuaranteedAmt;
                                        end;
                                    ProductMatrix."contributes to score as"::Terminate:
                                        begin
                                            NoofGuarantor := setGuarantorCount(AccountNo, SourceNo);
                                            if LoanProduct.Get(ProductCode) then begin
                                                if NoofGuarantor < LoanProduct."Minimum Guarantors" then
                                                    Error(ProductMatrix."Failure Response");
                                            end else
                                                ParamScore := Amount;
                                        end;
                                end;//end COMPUTATION case
                            end; //end BASE CASE:Guarantors

                        //gggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggggGROSS SALARY
                        ProductMatrix."parameter base"::"Gross Salary":
                            begin
                                case ProductMatrix."Contributes To Score As" of
                                    //Computed As
                                    ProductMatrix."contributes to score as"::Ceiling:
                                        begin
                                            case ProductMatrix."Parameter Scope" of
                                                ProductMatrix."parameter scope"::General:
                                                    begin
                                                        if LoanProduct.Get(ProductCode) then
                                                            if (Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments" > (MemberTrans."Gross Salary" - (MemberTrans."Loan Balance" + MemberTrans."Loan Balance")) * ProductMatrix.Factor then begin
                                                                OutPut := Format((Amount + CompIntReceivable(Amount, ProductCode)) / LoanProduct."Ordinary Default Intallments") + ' Exceeds ' + Format(ProductMatrix.Factor) + ' of the Basic Pay ' + Format(MemberTrans.Basic);
                                                                ParamScore := 0;
                                                                Amount := MemberTrans.Basic * ProductMatrix.Factor * LoanProduct."Ordinary Default Intallments";
                                                            end else
                                                                ParamScore := MemberTrans.Basic * ProductMatrix.Factor;
                                                    end;
                                                ProductMatrix."parameter scope"::"Long Term":
                                                    begin
                                                        if LoanProduct.Get(ProductCode) then
                                                            if Amount / LoanProduct."Ordinary Default Intallments" > (MemberTrans."Gross Salary" - MemberTrans."Loan Balance") * ProductMatrix.Factor then begin
                                                                OutPut := Format(Amount / LoanProduct."Ordinary Default Intallments") + ' Exceeds ' + Format(ProductMatrix.Factor) + ' of the Basic Pay ' + Format(MemberTrans.Basic);
                                                                ParamScore := 0;
                                                                Amount := MemberTrans.Basic * ProductMatrix.Factor * LoanProduct."Ordinary Default Intallments";
                                                            end else
                                                                ParamScore := MemberTrans.Basic * ProductMatrix.Factor;
                                                    end;
                                                ProductMatrix."parameter scope"::"Short Term":
                                                    begin
                                                        if LoanProduct.Get(ProductCode) then
                                                            if Amount / LoanProduct."Ordinary Default Intallments" > (MemberTrans."Gross Salary" - MemberTrans."Loan Balance") * ProductMatrix.Factor then begin
                                                                OutPut := Format(Amount / LoanProduct."Ordinary Default Intallments") + ' Exceeds ' + Format(ProductMatrix.Factor) + ' of the Basic Pay ' + Format(MemberTrans.Basic);
                                                                ParamScore := 0;
                                                                Amount := MemberTrans.Basic * ProductMatrix.Factor * LoanProduct."Ordinary Default Intallments";
                                                            end else
                                                                ParamScore := MemberTrans.Basic * ProductMatrix.Factor;
                                                    end;//end short term OPTION
                                            end;//end SCOPE Case
                                        end;//end CEILING OPTION
                                end;//end COMPUTATION case
                            end;//end BASE CASE:Gross Salary

                    end;//end MAIN CASE
                        //END;//end FORMULA COMPUTATION IF
                        //rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrssssssssssSAVE SCORE BY SOURCE
                    saveRequest(AccountNo, ProductMatrix."Loan Product Code", ProductMatrix."Parameter Code", OutPut, Amount, ParamScore, CalculatedSuccess, CalculatedFail);
                    if Source = true then
                        updateLoanApplication(AccountNo, ProductMatrix."Loan Product Code", ProductMatrix."Parameter Code", SourceNo, ParamScore, Amount, CalculatedSuccess, CalculatedFail, ProductMatrix."Application Priority");
                until ProductMatrix.Next = 0;
            end;//end Product Matrix Search
        end else//End Member Transaction Record
            Error('Member Transaction check failure');
    end;


    procedure UpdateMemberData(var AccountNo: Code[20])
    var
        MemberTransactionRec: Record "DCS Member Transaction";
        MemberNo: Code[20];
        LoanBalance: Decimal;
        InterestDue: Decimal;
        ShareCapital: Decimal;
        DepositContribution: Decimal;
        MemberRec: Record Members;
        LastDepositDate: Date;
        LastLoanRepayment: Date;
        LastWithdrawalDate: Date;
    begin
        /*MemberRec.RESET;
        MemberRec.SETRANGE(Status,MemberRec.Status::Active);
        IF MemberRec.FINDSET THEN BEGIN
          REPEAT */
        LoanBalance := 0;
        InterestDue := 0;
        ShareCapital := 0;
        DepositContribution := 0;
        LastDepositDate := 0D;
        LastLoanRepayment := 0D;
        LastWithdrawalDate := 0D;
        if MemberRec.Get(AccountNo) then begin
            //IF MemberRec."Debtors Type"= MemberRec."Debtors Type"::"4" THEN BEGIN
            if MemberTransactionRec.Get(MemberRec."No.") then begin
                MemberTransactionRec."Member No" := MemberRec."No.";
                MemberTransactionRec."Last Update" := CreateDatetime(Today, Time);
                MemberNo := MemberRec."No.";
                GetLoanBalances(MemberRec."No.", LoanBalance, InterestDue, ShareCapital, DepositContribution);
                MemberTransactionRec."Loan Balance" := LoanBalance + InterestDue;
                MemberTransactionRec."Expected Loan Repayment" := LoanBalance;
                //MemberTransactionRec."Last Repayment Date":=InterestDue;
                MemberTransactionRec."Deposits Contribution" := DepositContribution;
                // ERROR('%1',ShareCapital);
                MemberTransactionRec."Share Capital" := ShareCapital;
                setTransDate(MemberRec."No.", LastDepositDate, LastLoanRepayment, LastWithdrawalDate);
                MemberTransactionRec."Last Deposit Date" := LastDepositDate;
                MemberTransactionRec.Modify;
            end else begin
                MemberTransactionRec.Init;
                MemberTransactionRec."Member No" := MemberRec."No.";
                MemberTransactionRec."Last Update" := CreateDatetime(Today, Time);
                MemberNo := MemberRec."No.";
                GetLoanBalances(MemberNo, LoanBalance, InterestDue, ShareCapital, DepositContribution);
                MemberTransactionRec."Deposits Contribution" := DepositContribution;
                MemberTransactionRec."Share Capital" := ShareCapital;
                MemberTransactionRec."Loan Balance" := LoanBalance + InterestDue;
                MemberTransactionRec."Expected Loan Repayment" := LoanBalance;
                //MemberTransactionRec."Last Repayment Date":=InterestDue;
                setTransDate(MemberRec."No.", LastDepositDate, LastLoanRepayment, LastWithdrawalDate);
                MemberTransactionRec."Last Deposit Date" := LastDepositDate;

                MemberTransactionRec.Insert;
            end;
            //END;
        end;
        /* UNTIL MemberRec.NEXT=0;
       END;*/

    end;

    local procedure saveRequest(CustNo: Code[20]; ProductCode: Code[20]; ParameterCode: Code[20]; Output: Text; Amount: Decimal; ParamScore: Decimal; CalcSucc: Decimal; CalcFail: Decimal)
    var
        Request: Record "DCS Customer Credit Score";
    begin
        Request.Reset;
        if Request.Get(CustNo, ProductCode, ParameterCode) then
            Request.Delete;

        Request.Init;
        Request."Customer No." := CustNo;
        Request."Product Code" := ProductCode;
        Request."Parameter Code" := ParameterCode;
        Request.Score := ParamScore;
        Request."Calculated Success" := CalcSucc;
        Request."Calculated Failure" := CalcFail;
        Request."Qualifying Amount" := Amount;
        Request."General Output" := Output;
        Request.Insert(true);
    end;


    procedure FormulaBuilder(ParamCode: Code[20]; Formulastring: Text[250]; MemberNo: Code[20]; ProductCode: Code[20]; QualifyingAmount: Decimal; LoanNo: Code[20]; AppliedAmount: Decimal) Formula: Text[250]
    var
        Where: Text[30];
        Which: Text[30];
        i: Integer;
        TransCode: Code[20];
        Char: Text[1];
        FirstBracket: Integer;
        StartCopy: Boolean;
        FinalFormula: Text[250];
        ParamAmount: Decimal;
        AccSchedLine: Record "Acc. Schedule Line";
        ColumnLayout: Record "Column Layout";
        CalcAddCurr: Boolean;
        AccSchedMgt: Codeunit AccSchedManagement;
        FormulaCode: Text[250];
    begin
        FormulaCode := '';
        for i := 1 to StrLen(Formulastring) do begin
            Char := CopyStr(Formulastring, i, 1);
            if Char = '[' then StartCopy := true;
            if StartCopy then FormulaCode := FormulaCode + Char;
            //Copy Characters as long as is not within []
            if not StartCopy then
                FinalFormula := FinalFormula + Char;
            if Char = ']' then begin
                StartCopy := false;
                //Get FormulaCode
                Where := '=';
                Which := '[]';
                FormulaCode := DelChr(FormulaCode, Where, Which);
                //Get ParamAmount
                ParamAmount := setParameterData(FormulaCode, MemberNo, ProductCode, QualifyingAmount, LoanNo, AppliedAmount);
                //Reset Transcode
                FormulaCode := '';
                //Get Final Formula
                FinalFormula := FinalFormula + Format(ParamAmount);
                //End Get FormulaCode
            end;
        end;
        Formula := FinalFormula;
        exit(Formula);
    end;


    procedure setParameterData(ParameterCode: Code[20]; MemberNo: Code[20]; ProductCode: Code[20]; QualifyingAmount: Decimal; LoanNo: Code[20]; AppliedAmount: Decimal) ParamAmount: Decimal
    var
        ParamMatrix: Record "DCS Parameter Matrix";
        LoanProduct: Record "Product Factory";
        VendorRec: Record Vendor;
        VendLedgEntry: Record "Vendor Ledger Entry";
        MemberRec: Record Members;
        MemLedgEntry: Record "Credit Ledger Entry";
        FormulaText: Text[250];
        MemberTransactionRec: Record "DCS Member Transaction";
        ParamRepayAmt: Decimal;
        ParamPrincRepay: Decimal;
    begin
        if ParamMatrix.Get(ProductCode, ParameterCode) then begin
            case ParamMatrix."Parameter Base" of

                ParamMatrix."parameter base"::"Share Capital":
                    begin
                        if MemberTransactionRec.Get(MemberNo) then
                            ParamAmount := MemberTransactionRec."Share Capital";
                    end;

                ParamMatrix."parameter base"::Deposits:
                    begin
                        if MemberTransactionRec.Get(MemberNo) then
                            ParamAmount := MemberTransactionRec."Deposits Contribution";
                    end;

                ParamMatrix."parameter base"::"Net Salary":
                    begin
                        if MemberTransactionRec.Get(MemberNo) then
                            ParamAmount := MemberTransactionRec."Net Pay";
                    end;

                ParamMatrix."parameter base"::"Basic Salary":
                    begin
                        if MemberTransactionRec.Get(MemberNo) then
                            ParamAmount := MemberTransactionRec.Basic;
                    end;
                ParamMatrix."parameter base"::Repayment:
                    begin
                        case ParamMatrix."Parameter Scope" of
                            ParamMatrix."parameter scope"::"Current Product":
                                begin
                                    if LoanProduct.Get(ProductCode) then
                                        ParamAmount := (QualifyingAmount + CompIntReceivable(QualifyingAmount, ProductCode)) / LoanProduct."Ordinary Default Intallments";
                                end;//Current Product Option
                            ParamMatrix."parameter scope"::"Product Specific":
                                begin
                                    if LoanProduct.Get(ProductCode) then
                                        ParamAmount := (QualifyingAmount + CompIntReceivable(QualifyingAmount, ProductCode)) / LoanProduct."Ordinary Default Intallments";
                                end;//Current product specific Option
                            ParamMatrix."parameter scope"::"Current Application":
                                begin
                                    if LoanProduct.Get(ProductCode) then
                                        ParamAmount := (AppliedAmount + CompIntReceivable(AppliedAmount, ProductCode)) / LoanProduct."Ordinary Default Intallments";
                                end;//Current Current Applicatio Option
                        end;//Parameter Scope Case
                    end;
                ParamMatrix."parameter base"::Loans:
                    begin
                        case ParamMatrix."Parameter Scope" of
                            ParamMatrix."parameter scope"::"Product Specific":
                                begin
                                    ParamAmount := CompLoanBalance(MemberNo, ProductCode, ParamMatrix."parameter scope"::"Product Specific");
                                end;//Current Product Option
                            ParamMatrix."parameter scope"::LoanTopUp:
                                begin
                                    setTotalTopupRepay(ProductCode, MemberNo, LoanNo, ParamPrincRepay, ParamRepayAmt);
                                    ParamAmount := ParamPrincRepay;
                                end;//Current Product Option
                        end;//Parameter Scope Case
                    end;
            end;
        end;
    end;

    local procedure setRangeParameterScore(ParamCode: Code[20]; ParamVal: Decimal) ParamScore: Decimal
    var
        DCSParameterset: Record "DCS Parameter Range";
    begin
        DCSParameterset.Reset;
        DCSParameterset.SetRange("Parameter Code", ParamCode);
        DCSParameterset.SetFilter("Range MIN", '<=%1', ParamVal);
        DCSParameterset.SetFilter("Range MAX", '>=%1', ParamVal);
        if DCSParameterset.FindFirst then begin
            case DCSParameterset."Evaluation Method" of
                DCSParameterset."evaluation method"::"Flat Rate":
                    begin
                        ParamScore := DCSParameterset."Evaluation Factor";
                    end;
            end;
        end;
    end;

    local procedure setGradRangeParamScore(ParamCode: Code[20]; ParamVal: Decimal) ParamScore: Decimal
    var
        DCSParameterset: Record "DCS Parameter Range";
    begin
    end;

    local procedure updateLoanApplication(CustomerNo: Code[20]; ProductCode: Code[20]; ParameterCode: Code[20]; LoanNo: Code[20]; ParamScore: Decimal; Amount: Decimal; CalcSucc: Decimal; CalcFail: Decimal; Priority: Integer)
    var
        LoanAppScore: Record "Loan Application Credit Score";
        LoanRec: Record Loans;
    begin
        if LoanAppScore.Get(CustomerNo, LoanNo, ParameterCode) then begin
            LoanAppScore.Score := ParamScore;
            LoanAppScore.Priority := Priority;
            LoanAppScore."Qualifying Amount" := Amount;
            LoanAppScore."Calculated Success" := CalcSucc;
            LoanAppScore."Calculated Failure" := CalcFail;
            LoanAppScore.Modify(true);
        end else begin
            LoanAppScore."Loan No." := LoanNo;
            LoanAppScore.Priority := Priority;
            LoanAppScore."Product Code" := ProductCode;
            LoanAppScore."Parameter Code" := ParameterCode;
            LoanAppScore.Validate("Parameter Code");
            LoanAppScore."Customer No." := CustomerNo;
            LoanAppScore."Calculated Success" := CalcSucc;
            LoanAppScore."Calculated Failure" := CalcFail;
            LoanAppScore.Score := ParamScore;
            LoanAppScore."Qualifying Amount" := Amount;
            LoanAppScore.Insert(true);
        end;
        if LoanRec.Get(LoanNo) then begin
            LoanRec."Recommended Amount" := Amount;
            LoanRec."Approved Amount" := Amount;
            LoanRec.Modify(true);
        end;
    end;


    procedure GetLoanParameters(LoanProduct: Code[20]; LoanNo: Code[20]; MemberNo: Code[20])
    var
        ParamAmount: Decimal;
        FormulaText: Text;
    begin
        /*LoanAppParametersRec.SETRANGE(LoanAppParametersRec."Product Code",LoanProduct);
        IF LoanAppParametersRec.FINDSET THEN
        BEGIN
          REPEAT
            IF NOT LoanAppParametersRec."Formula Calculate" THEN
               ParamAmount:=GetParameterData(LoanAppParametersRec.Parameter,MemberNo,LoanProduct)
            ELSE BEGIN
               FormulaText:=PureFormula(LoanAppParametersRec.Parameter,LoanAppParametersRec.Formula,MemberNo,LoanProduct);
               IF (FormulaText<>'') OR (FormulaText<>'0') THEN
               ParamAmount:=FormulaResult(FormulaText);
               ParamAmount:=ROUND(ParamAmount,0.01);
             //  MESSAGE(FormulaText);
            END;
        
            IF LoanAppLines.GET(LoanNo,LoanAppParametersRec.Parameter) THEN BEGIN
               LoanAppLines.Results:=ParamAmount;
               LoanAppLines.MODIFY;
        
            END;
        
          UNTIL LoanAppParametersRec.NEXT = 0;
        END;
        */

    end;


    procedure GetParameterData(ParameterCode: Code[20]; MemberNo: Code[20]; ProductCode: Code[20]) ParamAmount: Decimal
    var
        LoanProducts: Record "Loan Charges";
        VendorRec: Record Vendor;
        VendLedgEntry: Record "Vendor Ledger Entry";
        MemberRec: Record Members;
        MemLedgEntry: Record "Credit Ledger Entry";
        FormulaText: Text[250];
        MemberTransactionRec: Record "DCS Member Transaction";
    begin
        /*
        IF LoanAppParametersRec.GET(ProductCode,ParameterCode) THEN BEGIN
        
        CASE LoanAppParametersRec."Parameter Type" OF
        
          LoanAppParametersRec."Parameter Type"::"Net Salary":
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec."Net Pay";
          END;
        
            LoanAppParametersRec."Parameter Type"::Earnings:
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec.Earnings;
          END;
        
          LoanAppParametersRec."Parameter Type"::Deductions:
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec.Deductions;
          END;
        
        
          LoanAppParametersRec."Parameter Type"::"Gross Pay":
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec."Gross Salary";
          END;
        
          LoanAppParametersRec."Parameter Type"::"Other Income":
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec."Other Income";
          END;
        
         LoanAppParametersRec."Parameter Type"::Basic:
           BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec.Basic;
          END;
        
          LoanAppParametersRec."Parameter Type"::Principal:
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec."Expected Loan Repayment";
          END;
        
          LoanAppParametersRec."Parameter Type"::Interest:
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec."Last Repayment Date";
          END;
          LoanAppParametersRec."Parameter Type"::Securities:
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec."Loan Security";
          END;
        
          LoanAppParametersRec."Parameter Type"::Bridge:
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec.Bridge;
          END;
        
          LoanAppParametersRec."Parameter Type"::"Interest Rate":
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec."Interest Rate";
          END;
        
          LoanAppParametersRec."Parameter Type"::Installments:
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
            ParamAmount:=MemberTransactionRec.Installments;
          END;
        
        
          LoanAppParametersRec."Parameter Type"::"CRB Rating":
          BEGIN
            IF MemberTransactionRec.GET(MemberNo) THEN
           // ParamAmount:=;
                   ;
           END;
        END;
        
        IF ParamAmount=0 THEN BEGIN
         IF  LoanAppParametersRec."Formula Calculate" THEN
               FormulaText:=PureFormula(LoanAppParametersRec.Parameter,LoanAppParametersRec.Formula,MemberNo,LoanAppParametersRec."Product Code");
               ParamAmount:=FormulaResult(FormulaText);
        END;
        END;*/

    end;


    procedure GetLoanBalances(MemberNo: Code[20]; var LoanBalance: Decimal; var InterestDue: Decimal; var ShareCapital: Decimal; var DepositContribution: Decimal)
    var
        MemberLedgEntry: Record "Credit Ledger Entry";
        SavingAcc: Record "Savings Accounts";
        CreditAcc: Record "Credit Accounts";
        Product: Record "Product Factory";
        LoanRec: Record Loans;
    begin
        LoanRec.Reset;
        LoanRec.SetRange("Member No.", MemberNo);
        LoanRec.SetRange("Recovery Mode", LoanRec."recovery mode"::Checkoff);
        if LoanRec.Find('-') then begin
            repeat
                LoanRec.CalcFields("Outstanding Balance");
                //MESSAGE('Bal %1',LoanRec."Outstanding Balance");

                LoanBalance := LoanBalance + LoanRec."Outstanding Balance";
            until LoanRec.Next = 0;
        end;
        MemberLedgEntry.Reset;
        MemberLedgEntry.SetCurrentkey("Customer No.");
        MemberLedgEntry.SetRange("Customer No.", MemberNo);
        MemberLedgEntry.SetFilter("Transaction Type", '%1|%2', MemberLedgEntry."transaction type"::"Interest Due", MemberLedgEntry."transaction type"::"Interest Paid");
        MemberLedgEntry.CalcSums(Amount);
        InterestDue := MemberLedgEntry.Amount;

        SavingAcc.Reset;
        SavingAcc.SetRange("Member No.", MemberNo);
        SavingAcc.SetRange("Product Category", SavingAcc."product category"::"Share Capital");
        if SavingAcc.FindFirst then begin
            SavingAcc.CalcFields("Balance (LCY)");
            ShareCapital := Abs(SavingAcc."Balance (LCY)");
        end;

        /*
        MemberLedgEntry.RESET;
        MemberLedgEntry.SETCURRENTKEY("Customer No.");
        MemberLedgEntry.SETRANGE("Customer No.",MemberNo);
        MemberLedgEntry.SETRANGE("Transaction Type",MemberLedgEntry."Transaction Type"::"8");
        MemberLedgEntry.CALCSUMS(Amount);
        */
        SavingAcc.Reset;
        SavingAcc.SetRange("Member No.", MemberNo);
        SavingAcc.SetRange("Product Category", SavingAcc."product category"::"Deposit Contribution");
        if SavingAcc.FindFirst then begin
            repeat
                SavingAcc.CalcFields("Balance (LCY)");
                DepositContribution := Abs(SavingAcc."Balance (LCY)");
            until SavingAcc.Next = 0;
        end;

    end;


    procedure ComputeBridge(MemberNo: Code[20]; var BridgeAmount: Decimal; LoanNo: Code[20]; TopupAmount: Decimal)
    begin
        /*
        Topup.SETCURRENTKEY("Loan No");
        Topup.SETRANGE("Loan No",LoanNo);
        Topup.CALCSUMS("Use Perc");
        Topup.CALCSUMS("Loan Type");
        BridgeAmount:=Topup."Use Perc"+Topup."Loan Type";
        */

    end;


    procedure ComputeTopup(MemberNo: Code[20]; var BridgeAmount: Decimal; LoanNo: Code[20]; TopupAmount: Decimal)
    begin
        /*
        Topup.SETCURRENTKEY("Loan No");
        Topup.SETRANGE("Loan No",LoanNo);
        Topup.CALCSUMS("Use Perc");
        Topup.CALCSUMS("Loan Type");
        BridgeAmount:=Topup."Use Perc"+Topup."Loan Type";
        */

    end;


    procedure ComputeSalaries(MemberNo: Code[20]; LoanNo: Code[20]; var Basic: Decimal; var Earnings: Decimal; var Deductions: Decimal; var NetSalary: Decimal)
    var
        SalDetails: Record "Appraisal Salary Details";
    begin
        //compute Basic
        SalDetails.Reset;
        SalDetails.SetRange(SalDetails."Client Code", MemberNo);
        SalDetails.SetRange(SalDetails."Loan No", LoanNo);
        SalDetails.SetRange(SalDetails.Type, SalDetails.Type::Basic);
        SalDetails.CalcSums(Amount);
        Basic := SalDetails.Amount;

        //Computer Earnings
        SalDetails.Reset;
        SalDetails.SetRange(SalDetails."Client Code", MemberNo);
        SalDetails.SetRange(SalDetails."Loan No", LoanNo);
        SalDetails.SetFilter(SalDetails.Type, '=%1|%2', SalDetails.Type::Earnings, SalDetails.Type::"Other Allowances");
        SalDetails.CalcSums(Amount);
        Earnings := SalDetails.Amount;

        //compute deduction
        SalDetails.Reset;
        SalDetails.SetRange(SalDetails."Client Code", MemberNo);
        SalDetails.SetRange(SalDetails."Loan No", LoanNo);
        SalDetails.SetRange(SalDetails.Type, SalDetails.Type::Deductions);
        SalDetails.CalcSums(Amount);
        Deductions := SalDetails.Amount;

        NetSalary := (Basic + Earnings) - Deductions;
    end;


    procedure PureFormula(ParamCode: Code[20]; Formulastring: Text[250]; MemberNo: Code[20]; ProductCode: Code[20]) Formula: Text[250]
    var
        Where: Text[30];
        Which: Text[30];
        i: Integer;
        TransCode: Code[20];
        Char: Text[1];
        FirstBracket: Integer;
        StartCopy: Boolean;
        FinalFormula: Text[250];
        ParamAmount: Decimal;
        AccSchedLine: Record "Acc. Schedule Line";
        ColumnLayout: Record "Column Layout";
        CalcAddCurr: Boolean;
        AccSchedMgt: Codeunit AccSchedManagement;
        FormulaCode: Text[250];
    begin
        FormulaCode := '';
        for i := 1 to StrLen(Formulastring) do begin
            Char := CopyStr(Formulastring, i, 1);
            if Char = '[' then StartCopy := true;
            if StartCopy then FormulaCode := FormulaCode + Char;
            //Copy Characters as long as is not within []
            if not StartCopy then
                FinalFormula := FinalFormula + Char;
            if Char = ']' then begin
                StartCopy := false;
                //Get FormulaCode
                Where := '=';
                Which := '[]';
                FormulaCode := DelChr(FormulaCode, Where, Which);
                //Get ParamAmount
                ParamAmount := GetParameterData(FormulaCode, MemberNo, ProductCode);
                //Reset Transcode
                FormulaCode := '';
                //Get Final Formula
                FinalFormula := FinalFormula + Format(ParamAmount);
                //End Get FormulaCode
            end;
        end;
        Formula := FinalFormula;
        exit(Formula);
    end;


    procedure FormulaResult(strFormula: Text[250]) Results: Decimal
    var
        AccSchedLine: Record "Acc. Schedule Line";
        ColumnLayout: Record "Column Layout";
        CalcAddCurr: Boolean;
        AccSchedMgt: Codeunit AccSchedManagement;
    begin
        Results :=
         AccSchedMgt.EvaluateExpression(true, strFormula, AccSchedLine, ColumnLayout, CalcAddCurr);
    end;


    procedure UpdateSingleData(MemberNo: Code[20]; LoanNo: Code[20])
    var
        MemberTransactionRec: Record "DCS Member Transaction";
        LoanBalance: Decimal;
        InterestDue: Decimal;
        ShareCapital: Decimal;
        DepositContribution: Decimal;
        Basic: Decimal;
        Earnings: Decimal;
        Deductions: Decimal;
        NetSalary: Decimal;
        Installments: Decimal;
        InterestRate: Decimal;
        ApplicationAmt: Decimal;
        SecurityAmt: Decimal;
    begin
        LoanBalance := 0;
        InterestDue := 0;
        ShareCapital := 0;
        DepositContribution := 0;
        Basic := 0;
        Earnings := 0;
        Deductions := 0;
        NetSalary := 0;
        if MemberTransactionRec.Get(MemberNo) then begin
            MemberTransactionRec."Member No" := MemberNo;
            MemberTransactionRec."Last Update" := CreateDatetime(Today, Time);
            GetLoanBalances(MemberNo, LoanBalance, InterestDue, ShareCapital, DepositContribution);
            MemberTransactionRec."Loan Balance" := LoanBalance + InterestDue;
            MemberTransactionRec."Deposits Contribution" := DepositContribution;
            MemberTransactionRec."Share Capital" := ShareCapital;
            ComputeSalaries(MemberNo, LoanNo, Basic, Earnings, Deductions, NetSalary);
            MemberTransactionRec."Gross Salary" := Basic + Earnings;
            MemberTransactionRec.Earnings := Earnings;
            MemberTransactionRec.Deductions := Deductions;
            MemberTransactionRec."Net Pay" := NetSalary;
            MemberTransactionRec.Basic := Basic;
            GetLoanData(LoanNo, Installments, InterestRate, ApplicationAmt);
            MemberTransactionRec.Installments := Installments;
            MemberTransactionRec."Interest Rate" := InterestRate;
            MemberTransactionRec."Requested Amount" := ApplicationAmt;
            GetSecurities(LoanNo, SecurityAmt);
            MemberTransactionRec."Loan Security" := SecurityAmt;
            MemberTransactionRec.Modify;
        end else begin
            MemberTransactionRec.Init;
            MemberTransactionRec."Member No" := MemberNo;
            MemberTransactionRec."Last Update" := CreateDatetime(Today, Time);
            GetLoanBalances(MemberNo, LoanBalance, InterestDue, ShareCapital, DepositContribution);
            MemberTransactionRec."Loan Balance" := LoanBalance + InterestDue;
            MemberTransactionRec."Deposits Contribution" := DepositContribution;
            MemberTransactionRec."Share Capital" := ShareCapital;
            ComputeSalaries(MemberNo, LoanNo, Basic, Earnings, Deductions, NetSalary);
            MemberTransactionRec."Gross Salary" := Basic + Earnings;
            MemberTransactionRec.Earnings := Earnings;
            MemberTransactionRec.Deductions := Deductions;
            MemberTransactionRec."Net Pay" := NetSalary;
            MemberTransactionRec.Basic := Basic;
            GetLoanData(LoanNo, Installments, InterestRate, ApplicationAmt);
            MemberTransactionRec.Installments := Installments;
            MemberTransactionRec."Interest Rate" := InterestRate;
            MemberTransactionRec."Requested Amount" := ApplicationAmt;
            GetSecurities(LoanNo, SecurityAmt);
            MemberTransactionRec."Loan Security" := SecurityAmt;
            MemberTransactionRec.Insert;
        end;
    end;


    procedure GetLoanData(LoanNo: Code[20]; var Installments: Decimal; var InterestRate: Decimal; var ApplicationAmt: Decimal)
    var
        LoanRec: Record Loans;
    begin
        if LoanRec.Get(LoanNo) then begin
            Installments := LoanRec.Installments;
            InterestRate := LoanRec.Interest;
            ApplicationAmt := LoanRec."Requested Amount"
        end;
    end;


    procedure GetSecurities(LoanNo: Code[20]; var SecurityAmt: Decimal)
    begin
        //LoanSecurityRec.RESET;
        //LoanSecurityRec.SETRANGE("Loan No.",LoanNo);
        //LoanSecurityRec.CALCSUMS("Amount Guaranteed");
        //SecurityAmt:=LoanSecurityRec."Amount Guaranteed";
    end;


    procedure CheckOtherParameters(MemberNo: Code[20]; var ActiveLoans: Integer; var LoanHits: Decimal; var DateofFirstLoanApp: Date; var Defaulter: Boolean)
    begin
    end;


    procedure setTransDate(MemberNo: Code[20]; var LastDepositdate: Date; var LastLoanRepayment: Date; var LastWithdrawalDate: Date)
    var
        MemberLedgEntry: Record "Credit Ledger Entry";
    begin
        MemberLedgEntry.Reset;
        MemberLedgEntry.SetCurrentkey("Customer No.", "Posting Date", "Currency Code");
        MemberLedgEntry.SetRange("Customer No.", MemberNo);
        MemberLedgEntry.SetRange("Transaction Type", MemberLedgEntry."transaction type"::" ");
        if MemberLedgEntry.FindLast then
            LastDepositdate := MemberLedgEntry."Posting Date";

        MemberLedgEntry.Reset;
        MemberLedgEntry.SetCurrentkey("Customer No.", "Posting Date", "Currency Code");
        MemberLedgEntry.SetRange("Customer No.", MemberNo);
        MemberLedgEntry.SetRange("Transaction Type", MemberLedgEntry."transaction type"::"Interest Due");
        if MemberLedgEntry.FindLast then
            LastLoanRepayment := MemberLedgEntry."Posting Date";

        MemberLedgEntry.Reset;
        MemberLedgEntry.SetCurrentkey("Customer No.", "Posting Date", "Currency Code");
        MemberLedgEntry.SetRange("Customer No.", MemberNo);
        MemberLedgEntry.SetRange("Transaction Type", MemberLedgEntry."transaction type"::"Interest Paid");
        if MemberLedgEntry.FindLast then
            LastWithdrawalDate := MemberLedgEntry."Posting Date";
    end;

    local procedure setLoanAmount(Product: Code[20]; MemberNo: Code[20]) LoanAmount: Decimal
    var
        DCSLoan: Record "DCS Loan Summary";
    begin
        DCSLoan.Reset;
        DCSLoan.SetRange(DCSLoan."Loan Product Type", Product);
        DCSLoan.SetRange("Member No.", MemberNo);
        if DCSLoan.FindSet then begin
            DCSLoan.CalcSums(DCSLoan."Loan Amount");
            LoanAmount := DCSLoan."Loan Amount";
        end;
    end;

    local procedure setRepaymentStatus(Product: Code[20]; MemberNo: Code[20]) Repayed: Decimal
    var
        DCSLoan: Record "DCS Loan Summary";
    begin
        DCSLoan.Reset;
        DCSLoan.SetRange(DCSLoan."Loan Product Type", Product);
        DCSLoan.SetRange("Member No.", MemberNo);
        if DCSLoan.FindSet then begin
            DCSLoan.CalcSums(DCSLoan."Total Paid");
            Repayed := DCSLoan."Total Paid";
        end;
    end;

    local procedure setSalaryChannel(MemberNo: Code[20]) Channel: Boolean
    var
        AccountTrans: Record "Account Trans Summary";
        Vend: Record Vendor;
    begin
        Vend.Reset;
        //Vend.SETRANGE("BOSA Account No",MemberNo);
        if Vend.FindFirst then begin
            AccountTrans.Reset;
            AccountTrans.SetRange("Account No", Vend."No.");
            if AccountTrans.FindFirst then
                Channel := true;
        end;
    end;

    local procedure setSalaryFrequency(MemberNo: Code[20]; PeriodLength: DateFormula) Frequency: Integer
    var
        AccountTrans: Record "Account Trans Summary";
        Vend: Record Vendor;
        PeriodComputation: Text;
        StartDate: Date;
    begin
        PeriodComputation := '-' + Format(PeriodLength);
        StartDate := CalcDate(PeriodComputation, Today);
        Vend.Reset;
        //Vend.SETRANGE("BOSA Account No",MemberNo);
        if Vend.FindFirst then begin
            AccountTrans.Reset;
            AccountTrans.SetRange("Account No", Vend."No.");
            AccountTrans.SetRange("Posting Date", StartDate, Today);
            Frequency := AccountTrans.Count;
        end;
    end;

    local procedure setGuaranteedAmt(Account: Code[20]; LoanNo: Code[20]) AmtGuaranteed: Decimal
    var
        Guarantor: Record "Loan Guarantors and Security";
    begin
        Guarantor.Reset;
        Guarantor.SetRange("Loan No", LoanNo);
        Guarantor.SetRange("Member No", Account);
        Guarantor.CalcSums("Amount Guaranteed");
        AmtGuaranteed := Guarantor."Amount Guaranteed";
    end;

    local procedure setGuarantorCount(Account: Code[20]; LoanNo: Code[20]) GuarantorCount: Decimal
    var
        Guarantor: Record "Loan Guarantors and Security";
    begin
        Guarantor.Reset;
        Guarantor.SetRange("Loan No", LoanNo);
        Guarantor.SetRange("Member No", Account);
        Guarantor.CalcSums("Amount Guaranteed");
        GuarantorCount := Guarantor.Count;
    end;


    procedure CompIntReceivable(QualifyingAmount: Decimal; LoanProd: Code[20]) InterestPayable: Decimal
    var
        GenJnLn: Record "Gen. Journal Line";
        Repayment: Decimal;
        AccruedInt: Decimal;
        AccruedPrinc: Decimal;
        AccruedBal: Decimal;
        Interest: Decimal;
        Principal: Decimal;
        NoofInstallments: Integer;
        InterestRate: Decimal;
        LoanAmount: Decimal;
        Product: Record "Product Factory";
    begin
        if Product.Get(LoanProd) then begin
            InterestRate := Product."Interest Rate (Min.)";
            AccruedBal := QualifyingAmount;
            NoofInstallments := Product."Ordinary Default Intallments";
            case Product."Interest Calculation Method" of
                Product."interest calculation method"::Amortised:
                    begin
                        repeat
                            Repayment := ROUND((InterestRate / 12 / 100) / (1 - Power((1 + (InterestRate / 12 / 100)), -(NoofInstallments))) * (QualifyingAmount), 0.0001, '>');
                            Interest := ROUND(AccruedBal / 100 / 12 * InterestRate, 0.0001, '>');
                            AccruedInt := AccruedInt + Interest;
                            Principal := Repayment - Interest;
                            AccruedBal := AccruedBal - Principal;
                        until AccruedBal < 1;
                        InterestPayable := AccruedInt;
                    end;
                Product."interest calculation method"::"Reducing Balance":
                    begin
                        repeat
                            Principal := QualifyingAmount / NoofInstallments;
                            Interest := (InterestRate / 12 / 100) * AccruedBal;
                            AccruedInt := AccruedInt + Interest;
                            AccruedBal := AccruedBal - Principal;
                        until AccruedBal < 1;
                        InterestPayable := AccruedInt;
                    end;
                Product."interest calculation method"::"Straight Line":
                    begin
                        repeat
                            Principal := QualifyingAmount / NoofInstallments;
                            Interest := (InterestRate / 12 / 100) * QualifyingAmount;
                            AccruedInt := AccruedInt + Interest;
                            AccruedBal := AccruedBal - Principal;
                        until AccruedBal < 1;
                        InterestPayable := AccruedInt;
                    end;
                Product."interest calculation method"::"Reducing Flat":
                    begin
                        repeat
                            Principal := QualifyingAmount / NoofInstallments;
                            Interest := (InterestRate / 12 / 100) * QualifyingAmount;
                            AccruedInt := AccruedInt + Interest;
                            AccruedBal := AccruedBal - Principal;
                        until AccruedBal < 1;
                        InterestPayable := AccruedInt;
                    end;
            end;
        end;
    end;

    local procedure CompLoanBalance(MemberNo: Code[20]; Product: Code[20]; CompMethod: Option General,"Long Term","Short Term","Product Specific") TotalLoan: Decimal
    var
        LoanRec: Record Loans;
        RelatedProd: Record "Related Product";
        CreditAccount: Record "Credit Accounts";
    begin
        case CompMethod of
            Compmethod::"Product Specific":
                begin
                    RelatedProd.Reset;
                    RelatedProd.SetRange("Product Code", Product);
                    if RelatedProd.Find('-') then
                        repeat
                            LoanRec.Reset;
                            LoanRec.SetRange("Member No.", MemberNo);
                            LoanRec.SetRange("Loan Product Type", RelatedProd."Related Product Code");
                            if LoanRec.Find('-') then
                                repeat
                                    LoanRec.CalcFields("Outstanding Balance");
                                    TotalLoan += LoanRec."Outstanding Balance";
                                until LoanRec.Next = 0;
                        until RelatedProd.Next = 0;
                end;
        end;
    end;

    local procedure CompSummLoanBalance(MemberNo: Code[20]; Product: Code[20]; CompMethod: Option General,"Long Term","Short Term","Product Specific") TotalLoan: Decimal
    var
        SummLoan: Record "DCS Loan Summary";
        RelatedProd: Record "Related Product";
        CreditAccount: Record "Credit Accounts";
    begin
        case CompMethod of
            Compmethod::"Product Specific":
                begin
                    RelatedProd.Reset;
                    RelatedProd.SetRange("Product Code", Product);
                    if RelatedProd.Find('-') then
                        repeat
                            SummLoan.Reset;
                            SummLoan.SetRange("Member No.", MemberNo);
                            SummLoan.SetRange("Loan Product Type", RelatedProd."Related Product Code");
                            if SummLoan.Find('-') then
                                repeat
                                    SummLoan.CalcFields("Outstanding Balance");
                                    TotalLoan += SummLoan."Outstanding Balance";
                                until SummLoan.Next = 0;
                        until RelatedProd.Next = 0;
                end;
        end;
    end;

    local procedure setTotalTopupRepay(Product: Code[20]; MemberNo: Code[20]; LoanNo: Code[20]; var TotalTopUpBalance: Decimal; var TotalTopUpRepayment: Decimal)
    var
        RelatedProduct: Record "Related Product";
        Loan: Record Loans;
        LoanTop: Record "Loans Top up";
    begin
        LoanTop.Reset;
        LoanTop.SetRange("Loan No.", LoanNo);
        LoanTop.SetRange("Client Code", MemberNo);
        if LoanTop.Find('-') then
            repeat
                TotalTopUpBalance += LoanTop."Principle Top Up";
                if Loan.Get(LoanTop."Loan Top Up") then
                    TotalTopUpRepayment += Loan.Repayment;
            until LoanTop.Next = 0;
    end;

    local procedure setOtherCommit(LoanNo: Code[20]) TotalCommitt: Decimal
    var
        Committment: Record "Other Commitements Clearance";
    begin
        Committment.Reset;
        Committment.SetRange("Loan No.", LoanNo);
        Committment.SetRange("Affects 2/3 Rule", true);
        if Committment.FindSet then
            Committment.CalcSums("Monthly Deduction");
        TotalCommitt := Committment."Monthly Deduction";
    end;

    local procedure setOtherIncome(LoanNo: Code[20]; MemberNo: Code[20]) OtherTaxation: Decimal
    var
        OtherIncome: Record "Appraisal Salary Details";
    begin
        OtherIncome.Reset;
        OtherIncome.SetRange("Loan No", LoanNo);
        OtherIncome.SetRange("Client Code", MemberNo);
        OtherIncome.SetRange(Type, OtherIncome.Type::"Other Allowances");
        if OtherIncome.FindSet then
            OtherIncome.CalcSums(Amount);
        OtherTaxation := 0.3 * OtherIncome.Amount;
    end;
}
