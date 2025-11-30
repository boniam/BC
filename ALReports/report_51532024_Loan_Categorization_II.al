#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532024 "Loan Categorization II"
{
    ProcessingOnly = true;
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans; Loans)
        {
            CalcFields = "Outstanding Balance", "Outstanding Interest", "Outstanding Bills", "Last Principal Pay Date";
            DataItemTableView = where("Outstanding Balance" = filter(> 0), "Disbursement Date" = filter(<> ''), "Expected Date of Completion" = filter(<> ''), "Approved Amount" = filter(> 0), "Loan Principle Repayment" = filter(> 0));
            RequestFilterFields = "Loan No.";
            column(ReportForNavId_1; 1)
            {
            }
            column(LoanNo; Loans."Loan No.")
            {
            }
            column(LoanProduct; Loans."Loan Product Type")
            {
            }
            column(DayArrears; Loans."Days In Arrears")
            {
            }
            column(Sasra; Loans."Loans Category-SASRA")
            {
            }
            column(dafaulted; Loans.Defaulted)
            {
            }
            column(bala; Loans."Outstanding Balance")
            {
            }
            column(int; Loans."Outstanding Interest")
            {
            }

            trigger OnAfterGetRecord()
            begin

                SASRACategory.Reset;
                SASRACategory.SetRange("Loan No.", Loans."Loan No.");
                if SASRACategory.Find('-') then
                    SASRACategory.Delete;

                Clear(ExpectedPaid);
                Clear(PrinciplePaid);
                Clear(InterestPaid);
                Clear(AmtDefaulted);
                Clear(AmtPaid);
                Clear(CountMonths);
                Clear(InstallmentsPaid);

                CountMonths := 0;
                AmtDefaulted := 0;
                CurrentRecordNo += 1;
                ExpectedBal := 0;
                ExpectedPaid := 0;
                InstallmentsPaid := 0;
                AmtPaid := 0;
                InterestPaid := 0;
                PrinciplePaid := 0;

                RSchedule.Reset;
                RSchedule.SetCurrentkey("Repayment Date");
                RSchedule.SetAscending("Repayment Date", true);
                RSchedule.SetFilter("Repayment Date", '..%1', PostingDate);
                RSchedule.SetRange(RSchedule."Loan No.", Loans."Loan No.");
                if RSchedule.FindFirst then begin
                    RSchedule.CalcSums("Principal Repayment");
                    ExpectedPaid := RSchedule."Principal Repayment";
                    InstallmentsPaid := RSchedule.Count;
                end;

                CreditLedgerEntry.Reset;
                CreditLedgerEntry.SetRange("Loan No", Loans."Loan No.");
                CreditLedgerEntry.SetFilter(CreditLedgerEntry."Posting Date", '..%1', PostingDate);
                CreditLedgerEntry.SetRange("Transaction Type", CreditLedgerEntry."transaction type"::Repayment);
                if CreditLedgerEntry.FindFirst then begin
                    CreditLedgerEntry.CalcSums(Amount);

                    PrinciplePaid := Abs(CreditLedgerEntry.Amount);
                end;

                CreditLedgerEntry.Reset;
                CreditLedgerEntry.SetRange("Loan No", Loans."Loan No.");
                CreditLedgerEntry.SetFilter(CreditLedgerEntry."Posting Date", '..%1', PostingDate);
                CreditLedgerEntry.SetRange("Transaction Type", CreditLedgerEntry."transaction type"::"Interest Paid");
                if CreditLedgerEntry.FindFirst then begin
                    CreditLedgerEntry.CalcSums(Amount);

                    InterestPaid := Abs(CreditLedgerEntry.Amount);
                end;

                AmtPaid := PrinciplePaid + InterestPaid;
                PrinciplePaid := Loans."Approved Amount" - Loans."Outstanding Balance";
                AmtDefaulted := ROUND(ExpectedPaid - PrinciplePaid, 0.01, '=');
                //MESSAGE('Def %1 Princ %2 Expec Paid %3 Install Paid %4',AmtDefaulted,PrinciplePaid,ExpectedPaid,InstallmentsPaid);
                if AmtDefaulted < 0 then AmtDefaulted := 0;
                // IF AmtDefaulted<=0 THEN CurrReport.SKIP;
                CountMonths := ROUND((AmtDefaulted / Loans."Loan Principle Repayment"), 1, '>');
                //MESSAGE('Amtdef %1 Princ %2 months %3',AmtDefaulted,Loans."Loan Principle Repayment",CountMonths);
                //CountMonths-=InstallmentsPaid;
                if CountMonths < 0 then CountMonths := 0;

                case CountMonths of
                    0:
                        Loans."Current Loans Category-SASRA" := Loans."current loans category-sasra"::Perfoming;
                    1:
                        Loans."Current Loans Category-SASRA" := Loans."current loans category-sasra"::Watch;
                    2 .. 6:
                        Loans."Current Loans Category-SASRA" := Loans."current loans category-sasra"::Substandard;
                    7 .. 12:
                        Loans."Current Loans Category-SASRA" := Loans."current loans category-sasra"::Doubtful;
                    else
                        Loans."Current Loans Category-SASRA" := Loans."current loans category-sasra"::Loss;
                end;


                SASRACategory.Init;
                SASRACategory."Loan No." := Loans."Loan No.";
                SASRACategory."Loans Category-SASRA" := Loans."Current Loans Category-SASRA";
                if CountMonths > 0 then begin
                    SASRACategory."Defaulted Amount" := AmtDefaulted;
                    SASRACategory."Defaulted Months" := CountMonths;
                end;
                SASRACategory."As At" := PostingDate;
                SASRACategory.Insert;

                LastDueDate := Loans."Last Principal Pay Date";

                if LastDueDate <> 0D then begin

                    SASRACategory.Reset;
                    SASRACategory.SetRange("Loan No.", Loans."Loan No.");
                    if SASRACategory.FindFirst then
                        SASRACategory.Delete;

                    if LastDueDate > CalcDate('-30D', Today) then begin
                        Loans."Varied Loans Category-SASRA" := Loans."varied loans category-sasra"::Perfoming;

                    end else if LastDueDate > CalcDate('-60D', Today) then begin
                        Loans."Varied Loans Category-SASRA" := Loans."varied loans category-sasra"::Watch;

                    end else if LastDueDate > CalcDate('-210D', Today) then begin
                        Loans."Varied Loans Category-SASRA" := Loans."varied loans category-sasra"::Substandard;

                    end else if LastDueDate > CalcDate('-365D', Today) then begin
                        Loans."Varied Loans Category-SASRA" := Loans."varied loans category-sasra"::Doubtful;

                    end else begin
                        Loans."Varied Loans Category-SASRA" := Loans."varied loans category-sasra"::Loss;

                    end;
                    if Loans."Outstanding Balance" <= ExpectedPaid then begin
                        //Loans."Varied Loans Category-SASRA":=Loans."Varied Loans Category-SASRA"::Perfoming;
                    end;

                    if (Loans."Outstanding Balance" > 0) and (Today > Loans."Expected Date of Completion") then
                        Loans."Varied Loans Category-SASRA" := Loans."varied loans category-sasra"::Loss;

                    Loans.Modify;

                    SASRACategory.Init;
                    SASRACategory."Loan No." := Loans."Loan No.";
                    SASRACategory."Loans Category-SASRA" := Loans."Varied Loans Category-SASRA";
                    SASRACategory."Defaulted Amount" := AmtDefaulted;
                    SASRACategory."Defaulted Months" := ROUND((PostingDate - Loans."Last Principal Pay Date") / 30, 1, '=');
                    SASRACategory."As At" := PostingDate;
                    SASRACategory.Insert;
                end;

                ProgressWindow.Update(2, CurrentRecordNo);
                ProgressWindow.Update(3, NoOfRecords);
                ProgressWindow.Update(1, ROUND(CurrentRecordNo / NoOfRecords * 10000, 1));
            end;

            trigger OnPostDataItem()
            begin
                ProgressWindow.Close;
                Message('Done!!!');
            end;

            trigger OnPreDataItem()
            begin
                Counter := 0;

                ProgressWindow.Open('Generating Categories:     @1@@@@@@@@@\'
                                            + 'Counter           #2#########'
                                            + 'Total             #3#########'
                                            + 'Press Esc to abort');

                if PostingDate = 0D then
                    PostingDate := Today;

                NoOfRecords := Loans.Count;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("As At"; PostingDate)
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
        SASRACategory: Record "SASRA Categorization";
        RSchedule: Record "Loan Repayment Schedule";
        NoOfRecords: Integer;
        CurrentRecordNo: Integer;
        LoansProcess: Codeunit "Loans Process";
        AmtDefaulted: Decimal;
        ExpectedPaid: Decimal;
        ExpectedBal: Decimal;
        InstallmentsPaid: Integer;
        CreditLedgerEntry: Record "Credit Ledger Entry";
        PrinciplePaid: Decimal;
        InterestPaid: Decimal;
        AmtPaid: Decimal;
        LastDueDate: Date;
        Counter: Integer;
        ProgressWindow: Dialog;
        CountMonths: Integer;
        PostingDate: Date;
}
