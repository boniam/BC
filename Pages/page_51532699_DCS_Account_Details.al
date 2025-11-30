#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532699 "DCS Account Details"
{
    PageType = List;
    SourceTable = "Savings Accounts";
    SourceTableView = where("Transactional Mobile No" = const('<>'''''));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("BOSA Account No"; Rec."Member No.")
                {
                    ApplicationArea = All;
                    Caption = 'BOSA Account No';
                }
                field("MPESA Mobile No"; Rec."Transactional Mobile No")
                {
                    ApplicationArea = All;
                    Caption = 'MPESA Mobile No';
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
                field("Deposit Contribution"; GetDepositContribution)
                {
                    ApplicationArea = All;
                    Caption = 'Deposit Contribution';
                }
                field("Share Capital"; GetShareCapital)
                {
                    ApplicationArea = All;
                    Caption = 'Share Capital';
                }
                field("Registration Fees"; GetRegistrationFee)
                {
                    ApplicationArea = All;
                    Caption = 'Registration Fees';
                }
                field("Gross Salary"; GetGrossSalary)
                {
                    ApplicationArea = All;
                    Caption = 'Gross Salary';
                }
                field("Net Salary"; GetNetSalary)
                {
                    ApplicationArea = All;
                    Caption = 'Net Salary';

                    trigger OnValidate()
                    begin
                        Vendor.Reset;
                    end;
                }
                field(Deductions; GetDeductions)
                {
                    ApplicationArea = All;
                    Caption = 'Deductions';
                }
                field("Expected Loan Repayments"; GetExpectedLoanRepayment)
                {
                    ApplicationArea = All;
                    Caption = 'Expected Loan Repayments';
                }
                field("Last Loan Repayment Date"; GetLastRepaymentDate)
                {
                    ApplicationArea = All;
                    Caption = 'Last Loan Repayment Date';
                }
                field("Total Loan repayments"; GetTotalLoanRepayments)
                {
                    ApplicationArea = All;
                    Caption = 'Total Loan repayments';
                }
                field("No of Active Loans"; GetNumberOfActiveLoans)
                {
                    ApplicationArea = All;
                    Caption = 'No of Active Loans';
                }
                field("Date of Join"; GetDateOfJoin)
                {
                    ApplicationArea = All;
                    Caption = 'Date of Join';
                }
                field("Loan Balances - Filtered"; GetFilteredLoanBalance)
                {
                    ApplicationArea = All;
                    Caption = 'Loan Balances - Filtered';
                }
                field(Defaulter; IsDefaulter)
                {
                    ApplicationArea = All;
                }
                field("Standing Orders"; GetStandingOrders)
                {
                    ApplicationArea = All;
                }
                field("Direct Debits"; GetDirectDebits)
                {
                    ApplicationArea = All;
                }
                field("Loan Repayment Frequency"; GetLoanRepaymentFrequency)
                {
                    ApplicationArea = All;
                }
                field("Deposits Guaranteed"; GetDepositGuaranteed)
                {
                    ApplicationArea = All;
                }
                field("Other Income"; GetOtherIncome)
                {
                    ApplicationArea = All;
                }
                field("Qualified Amount"; GetQualifiedAmount)
                {
                    ApplicationArea = All;
                }
                field(Bridge; GetBridge)
                {
                    ApplicationArea = All;
                }
                field("Present VAF"; GetPresentVAF)
                {
                    ApplicationArea = All;
                }
                field("Loan Security"; GetLoanSecurity)
                {
                    ApplicationArea = All;
                }
                field("Has FOSA Commitments"; HasFOSACommitments)
                {
                    ApplicationArea = All;
                }
                field("FOSA Commitments"; GetFOSACommitments)
                {
                    ApplicationArea = All;
                }
                field("Salary Processed"; IsSalaryProcessed)
                {
                    ApplicationArea = All;
                }
                field("Last Deposit Date"; GetLastDepositDate)
                {
                    ApplicationArea = All;
                }
                field("Msacco Trans Frequency"; GetMSACCOTransFrequency)
                {
                    ApplicationArea = All;
                }
                field("Msacco Last Trans Date"; GetMSACCOLastTransDate)
                {
                    ApplicationArea = All;
                }
                field("FOSA Deposits"; "GetFOSA Deposits")
                {
                    ApplicationArea = All;
                }
                field("FOSA Transactions 1M"; GetFOSATransactions1M)
                {
                    ApplicationArea = All;
                }
                field("Class B Shares"; "GetClass B Shares")
                {
                    ApplicationArea = All;
                }
                field("Instant Loan Limit"; GetInstantLoanlimit)
                {
                    ApplicationArea = All;
                }
                field("Instant Loan Balance"; GetInstantLoanBalance)
                {
                    ApplicationArea = All;
                }
                field("Instant Loans Paid"; GetInstantLoansPaid)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        //Member.GET("Member No.");
    end;

    trigger OnInit()
    begin
        // Member.GET("Member No.")  ;
    end;

    var
        Member: Record Members;
        Vendor: Record Vendor;
        saccoAccount: Record "Savings Accounts";

    local procedure GetDepositContribution() depositContribution: Decimal
    begin
        saccoAccount.Reset;
        saccoAccount.SetRange("Product Type", 'UDF');
        saccoAccount.SetRange("Member No.", Rec."Member No.");
        if saccoAccount.Find('-') then begin
            saccoAccount.CalcFields(Balance);
            depositContribution := saccoAccount.Balance;
        end;
    end;

    local procedure GetShareCapital() shareCapital: Decimal
    begin
        saccoAccount.Reset;
        saccoAccount.SetRange("Product Type", 'SC');
        saccoAccount.SetRange("Member No.", Rec."Member No.");
        if saccoAccount.Find('-') then begin
            saccoAccount.CalcFields(Balance);
            shareCapital := saccoAccount.Balance;
        end;
    end;

    local procedure GetRegistrationFee() regFee: Decimal
    begin
        saccoAccount.Reset;
        saccoAccount.SetRange("Product Type", 'RFEE');
        saccoAccount.SetRange("Member No.", Rec."Member No.");
        if saccoAccount.Find('-') then begin
            saccoAccount.CalcFields(Balance);
            regFee := saccoAccount.Balance;
        end;
    end;

    local procedure GetGrossSalary() grossSal: Decimal
    begin
    end;

    local procedure GetNetSalary() netSal: Decimal
    var
        SalaryBuff: Record "Salary Lines";
    begin
        SalaryBuff.Reset;
        SalaryBuff.SetRange(SalaryBuff."Account No.", Rec."No.");
        SalaryBuff.SetRange(SalaryBuff.Posted, true);
        SalaryBuff.SetFilter(SalaryBuff.Date, '%1..%2', CalcDate('-35D', Today), Today);
        SalaryBuff.CalcSums(SalaryBuff.Amount);
        netSal := Abs(SalaryBuff.Amount);
    end;

    local procedure GetDeductions() deductions: Decimal
    begin
    end;

    local procedure GetExpectedLoanRepayment() expectedLoanRepay: Decimal
    var
        Loans: Record Loans;
        LoanRepSch: Record "Loan Repayment Schedule";
    begin
        expectedLoanRepay := 0;

        Loans.Reset;
        Loans.SetRange(Loans."Member No.", Rec."Member No.");
        Loans.SetRange(Posted, true);
        if Loans.Find('-') then begin
            repeat
                Loans.CalcFields(Loans."Outstanding Balance");
                if Loans."Outstanding Balance" > 0 then begin
                    LoanRepSch.Reset;
                    LoanRepSch.SetRange(LoanRepSch."Loan No.", Loans."Loan No.");
                    LoanRepSch.SetRange("Member No.", Rec."Member No.");
                    LoanRepSch.SetFilter("Repayment Date", '%1..%2', Loans."Disbursement Date", CalcDate('-1M', Today));
                    if LoanRepSch.Find('-') then
                        repeat

                            // IF LoanProd."Interest Calculation Method"=LoanProd."Interest Calculation Method"::"Instant Recovery" THEN
                            expectedLoanRepay := expectedLoanRepay + LoanRepSch."Principal Repayment"
                        //ELSE
                        //ExpectedRepay:=ExpectedRepay+LoanRepSch."Monthly Repayment";

                        until LoanRepSch.Next = 0;
                end;
            until Loans.Next = 0;
        end
    end;

    local procedure GetLastRepaymentDate() lastRepayDate: Date
    begin
    end;

    local procedure GetTotalLoanRepayments() totalLoanRepay: Decimal
    var
        Loans: Record Loans;
    begin
        Loans.Reset;
        Loans.SetRange("Member No.", Rec."Member No.");
        Loans.SetRange(Posted, true);
        if Loans.Find('-') then begin
            repeat
                Loans.CalcFields(Loans."Outstanding Balance");
                if Loans."Outstanding Balance" > 0 then begin
                    totalLoanRepay += Loans."Approved Amount" - Loans."Outstanding Balance";
                end;
            until Loans.Next = 0;
        end;

        /*MemberLedgentry.RESET;
        MemberLedgentry.SETCURRENTKEY("Customer No.");
        MemberLedgentry.SETRANGE("Customer No.","Member No.");
        MemberLedgentry.SETFILTER("Transaction Type",'%1|%2',MemberLedgentry."Transaction Type"::Loan,MemberLedgentry."Transaction Type"::Repayment);
        MemberLedgentry.CALCSUMS(Amount);
        totalLoanRepay+=MemberLedgentry.Amount;

      MemberLedgentry.RESET;
      MemberLedgentry.SETCURRENTKEY("Customer No.");
      MemberLedgentry.SETRANGE("Customer No.","Member No.");
      MemberLedgentry.SETFILTER("Transaction Type",'%1|%2',MemberLedgentry."Transaction Type"::"Interest Due",MemberLedgentry."Transaction Type"::"Interest Paid" );
      MemberLedgentry.CALCSUMS(Amount);
      totalLoanRepay+=MemberLedgentry.Amount;
         */

    end;

    local procedure GetNumberOfActiveLoans() activeLoans: Integer
    begin
    end;

    local procedure GetDateOfJoin() joinDate: Date
    begin
        if Member.Get(Rec."Member No.") then begin
            joinDate := Member."Registration Date"
        end;
    end;

    local procedure GetTotalLoanBalance() loanBal: Decimal
    begin
    end;

    local procedure GetFilteredLoanBalance() loanBal: Decimal
    begin
    end;

    local procedure IsDefaulter() defaulter: Boolean
    var
        Loans: Record Loans;
        CreditLedgEntry: Record "Credit Ledger Entry";
        lastPayDate: Date;
    begin
        defaulter := false;
        Loans.Reset;
        Loans.SetRange("Member No.", Rec."Member No.");
        Loans.SetRange(Posted, true);
        if Loans.Find('-') then begin
            repeat
                Loans.CalcFields(Loans."Outstanding Balance");
                if Loans."Outstanding Balance" > 0 then begin
                    if Loans."Loans Category-SASRA" <> Loans."loans category-sasra"::Perfoming then begin
                        /*CreditLedgEntry.RESET;
                        CreditLedgEntry.SETRANGE("Member No.", Loans."Member No.");
                        CreditLedgEntry.SETRANGE("Loan No", Loans."Loan No.");
                        CreditLedgEntry.SETRANGE("Transaction Type", CreditLedgEntry."Transaction Type"::Repayment);
                        CreditLedgEntry.SETCURRENTKEY("Posting Date");
                        CreditLedgEntry.ASCENDING(FALSE);
                        IF CreditLedgEntry.FINDFIRST() THEN BEGIN
                          lastPayDate := CreditLedgEntry."Posting Date";
                        END;

                        IF (TODAY - lastPayDate) > 31 THEN*/
                        defaulter := true;
                    end;
                end;
            until Loans.Next = 0;
        end;

    end;

    local procedure GetStandingOrders() sto: Decimal
    var
        StandingOrders: Record "Standing Order Header";
    begin
        StandingOrders.Reset;
        StandingOrders.SetRange(StandingOrders."Source Account No.", Rec."No.");
        StandingOrders.SetRange(StandingOrders.Status, StandingOrders.Status::Approved);
        StandingOrders.CalcSums(StandingOrders.Amount);
        sto := StandingOrders.Amount;
    end;

    local procedure GetDirectDebits() dDebits: Decimal
    begin
    end;

    local procedure GetLoanRepaymentFrequency() frequency: Integer
    begin
    end;

    local procedure GetDepositGuaranteed() deposits: Decimal
    begin
    end;

    local procedure GetOtherIncome() income: Decimal
    begin
    end;

    local procedure GetQualifiedAmount() qual: Decimal
    begin
    end;

    local procedure GetBridge() bridge: Decimal
    begin
    end;

    local procedure GetPresentVAF() presentVaf: Decimal
    begin
    end;

    local procedure GetLoanSecurity() lSecurity: Decimal
    begin
    end;

    local procedure HasFOSACommitments() fosaCommitments: Boolean
    begin
    end;

    local procedure GetFOSACommitments() fosaCommitments: Decimal
    begin
    end;

    local procedure IsSalaryProcessed() salProcessed: Boolean
    begin
    end;

    local procedure GetNoOfActiveLoans() activeLoans: Integer
    begin
    end;

    local procedure GetLastDepositDate() lastDepDate: Date
    begin
    end;

    local procedure GetMSACCOTransFrequency() msaccoTransFrequency: Integer
    begin
    end;

    local procedure GetMSACCOLastTransDate() lastTransDate: Date
    begin
    end;

    local procedure "GetFOSA Deposits"() fosaDeposits: Decimal
    begin
    end;

    local procedure GetFOSATransactions1M() fosaTrans: Decimal
    begin
    end;

    local procedure "GetClass B Shares"() classBShares: Decimal
    begin
    end;

    local procedure GetInstantLoanlimit() loanLimit: Decimal
    var
        loansDefaulted: Integer;
        Loans: Record Loans;
        CreditLedgEntry: Record "Credit Ledger Entry";
        lastPayDate: Date;
        ProdFac: Record "Product Factory";
    begin

        if ProdFac.Get('L17') then begin
            loanLimit := ProdFac."Maximum Loan Amount";
            Loans.Reset;
            Loans.SetRange("Member No.", Rec."Member No.");
            Loans.SetRange(Posted, true);
            Loans.SetRange("Loan Product Type", ProdFac."Product ID");
            if Loans.Find('-') then begin
                repeat
                    Loans.CalcFields(Loans."Outstanding Balance");
                    if Loans."Outstanding Balance" <= 0 then begin
                        CreditLedgEntry.Reset;
                        CreditLedgEntry.SetRange("Member No.", Loans."Member No.");
                        CreditLedgEntry.SetRange("Loan No", Loans."Loan No.");
                        CreditLedgEntry.SetRange("Transaction Type", CreditLedgEntry."transaction type"::Repayment);
                        CreditLedgEntry.SetCurrentkey("Posting Date");
                        CreditLedgEntry.Ascending(false);
                        if CreditLedgEntry.FindFirst() then begin
                            lastPayDate := CreditLedgEntry."Posting Date";
                        end;
                        if lastPayDate = 0D then begin
                            lastPayDate := CalcDate('-3M', Today);
                        end;
                        if (lastPayDate - Loans."Disbursement Date") >= 35 then begin
                            loansDefaulted += 1;
                        end else begin
                            // loansPaid := 0;
                        end;

                    end;
                until Loans.Next = 0;



                if loansDefaulted > 0 then begin
                    loanLimit := ROUND(ProdFac."Maximum Loan Amount" / (2 * loansDefaulted), 1, '=');
                end;



            end;
        end;
    end;

    local procedure GetInstantLoanBalance() loanBalance: Decimal
    var
        Loans: Record Loans;
    begin
        Loans.Reset;
        Loans.SetRange("Member No.", Rec."Member No.");
        Loans.SetRange(Posted, true);
        Loans.SetRange("Loan Product Type", 'L17');
        if Loans.Find('-') then begin
            repeat
                Loans.CalcFields(Loans."Outstanding Balance");
                if Loans."Outstanding Balance" > 0 then begin
                    loanBalance += Loans."Outstanding Balance";
                end;
            until Loans.Next = 0;
        end;
    end;

    local procedure GetInstantLoansPaid() loansPaid: Integer
    var
        Loans: Record Loans;
        CreditLedgEntry: Record "Credit Ledger Entry";
        lastPayDate: Date;
    begin
        Loans.Reset;
        Loans.SetRange("Member No.", Rec."Member No.");
        Loans.SetRange(Posted, true);
        Loans.SetRange("Loan Product Type", 'L17');
        if Loans.Find('-') then begin
            repeat
                Loans.CalcFields(Loans."Outstanding Balance");
                if Loans."Outstanding Balance" <= 0 then begin
                    CreditLedgEntry.Reset;
                    CreditLedgEntry.SetRange("Member No.", Loans."Member No.");
                    CreditLedgEntry.SetRange("Loan No", Loans."Loan No.");
                    CreditLedgEntry.SetRange("Transaction Type", CreditLedgEntry."transaction type"::Repayment);
                    CreditLedgEntry.SetCurrentkey("Posting Date");
                    CreditLedgEntry.Ascending(false);
                    if CreditLedgEntry.FindFirst() then begin
                        lastPayDate := CreditLedgEntry."Posting Date";
                    end;
                    if lastPayDate = 0D then begin
                        lastPayDate := CalcDate('-3M', Today);
                    end;
                    if (lastPayDate - Loans."Disbursement Date") <= 35 then begin
                        loansPaid += 1;
                    end else begin
                        loansPaid := 0;
                    end;

                end;
            until Loans.Next = 0;
        end;
    end;
}

