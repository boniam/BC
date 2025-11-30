#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532384 "Loans Variance Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loans Variance Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans; Loans)
        {
            DataItemTableView = where(Posted = const(true), "Outstanding Balance" = filter(> 0), Installments = filter(> 0), Interest = filter(> 0), "Disbursement Date" = filter(<> ''), "Repayment Start Date" = filter(<> ''));
            RequestFilterFields = "Loan No.", "Loan Product Type", "Outstanding Balance", "Date Filter";
            column(ReportForNavId_1; 1)
            {
            }
            column(CompInfoName; CompInfo.Name)
            {
            }
            column(CompInfoPicture; CompInfo.Picture)
            {
            }
            column(LoanNo_Loans; Loans."Loan No.")
            {
            }
            column(ApplicationDate_Loans; Loans."Application Date")
            {
            }
            column(LoanProductType_Loans; Loans."Loan Product Type")
            {
            }
            column(MemberNo_Loans; Loans."Member No.")
            {
            }
            column(RequestedAmount_Loans; Loans."Requested Amount")
            {
            }
            column(ApprovedAmount_Loans; Loans."Approved Amount")
            {
            }
            column(Interest_Loans; Loans.Interest)
            {
            }
            column(MemberName_Loans; Loans."Member Name")
            {
            }
            column(ApprovalDate_Loans; Loans."Approval Date")
            {
            }
            column(Installments_Loans; Loans.Installments)
            {
            }
            column(DisbursementDate_Loans; Loans."Disbursement Date")
            {
            }
            column(RepaymentStartDate_Loans; Loans."Repayment Start Date")
            {
            }
            column(ExpectedRepay; ExpectedRepay)
            {
            }
            column(Overdues; Overdues)
            {
            }
            column(IntDue; IntDue)
            {
            }
            column(ExpBalShedule; ExpBalShedule)
            {
            }
            column(IntPaid; IntPaid)
            {
            }
            column(AmtPaid; AmtPaid)
            {
            }
            column(TotalAmtPaid; TotalAmtPaid)
            {
            }
            column(Repayment_Loans; Loans.Repayment)
            {
            }
            column(WeekCount; WeekCount)
            {
            }
            column(OutstandingBalance_Loans; Loans."Outstanding Balance")
            {
            }
            column(ExpBal; ExpBal)
            {
            }
            column(VarianceAmt; VarianceAmt)
            {
            }
            column(Bal; SavingsAccountBalance)
            {
            }
            column(SchedInt; SchedInt)
            {
            }
            column(SchedRep; SchedRep)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SchedRep := 0;
                IntBF := 0;
                ExpBal := 0;
                IntDue := 0;
                VarianceAmt := 0;
                AmtPaid := 0;
                IntPaid := 0;
                ExpBalShedule := 0;
                TotalAmtPaid := 0;

                //AmtPaid:=(Loans."Approved Amount"-Loans."Outstanding Balance");

                CreditLedgers.Reset;
                CreditLedgers.SetRange("Loan No", Loans."Loan No.");
                CreditLedgers.SetRange("Customer No.", Loans."Loan Account");
                CreditLedgers.SetRange("Transaction Type", CreditLedgers."transaction type"::Repayment);
                if CreditLedgers.Find('-') then begin
                    CreditLedgers.CalcSums(Amount);
                    AmtPaid := CreditLedgers.Amount * -1;
                end;
                CreditLedgers.Reset;
                CreditLedgers.SetRange("Loan No", Loans."Loan No.");
                CreditLedgers.SetRange("Customer No.", Loans."Loan Account");
                CreditLedgers.SetRange("Transaction Type", CreditLedgers."transaction type"::"Interest Paid");
                if CreditLedgers.Find('-') then begin
                    CreditLedgers.CalcSums(Amount);
                    IntPaid := CreditLedgers.Amount * -1;
                end;

                if (ExpectedRepay < 0) then ExpectedRepay := 0;

                LnRepSched.Reset;
                LnRepSched.SetRange("Loan No.", Loans."Loan No.");
                if not LnRepSched.Find('-') then LoanProcess.GenerateSchedule(Loans."Loan No.");


                LnRepSched.Reset;
                LnRepSched.SetRange("Loan No.", Loans."Loan No.");
                if LnRepSched.Find('-') then begin
                    LnRepSched.CalcSums("Principal Repayment");
                    ExpBalShedule := LnRepSched."Principal Repayment";
                end;

                RepSched.Reset;
                RepSched.SetRange(RepSched."Loan No.", Loans."Loan No.");
                RepSched.SetFilter(RepSched."Repayment Date", '..%1', "As At(Date)");
                if RepSched.Find('-') then begin
                    RepSched.CalcSums(RepSched."Monthly Interest", RepSched."Principal Repayment");
                    SchedRep := RepSched."Principal Repayment";
                    SchedInt := RepSched."Monthly Interest";
                end;

                TotalAmtPaid := AmtPaid + IntPaid;

                ExpectedRepay := SchedRep + SchedInt;
                ExpBal := ExpBalShedule - ExpectedRepay;
                VarianceAmt := ExpectedRepay - TotalAmtPaid;
            end;

            trigger OnPreDataItem()
            begin
                if "As At(Date)" = 0D then "As At(Date)" := Today;

                CompInfo.Get();
                CompInfo.CalcFields(Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("As At(Date)"; "As At(Date)")
                {
                    ApplicationArea = All;
                    Caption = 'As At(Date)';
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
        GrandApproved: Decimal;
        CompInfo: Record "Company Information";
        GrandOutst: Decimal;
        HesabuYaSiku: Integer;
        HesabuYote: Integer;
        IssueDate: Date;
        SavingsAccounts: Record "Savings Accounts";
        SavingsAccountBalance: Decimal;
        WeekCount: Decimal;
        "As At(Date)": Date;
        ExpectedRepay: Decimal;
        Overdues: Decimal;
        IntBF: Decimal;
        GroupName: Text[30];
        V: Integer;
        ExpBal: Decimal;
        RepSched: Record "Loan Repayment Schedule";
        LnRepSched: Record "Loan Repayment Schedule";
        SchedRep: Decimal;
        VarianceAmt: Decimal;
        CreditLedgers: Record "Credit Ledger Entry";
        IntDue: Decimal;
        ExpBalShedule: Decimal;
        IntPaid: Decimal;
        AmtPaid: Decimal;
        TotalAmtPaid: Decimal;
        GroupAcc: Record Members;
        AccountName: Text[250];
        CustM: Record Members;
        LoanProcess: Codeunit "Loans Process";
        SchedInt: Decimal;
}
