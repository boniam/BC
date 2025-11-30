#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532300 "Loan Guaranteed"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Guaranteed.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Members;Members)
        {
            RequestFilterFields = "No.","Payroll/Staff No./Farm No.";
            column(ReportForNavId_1; 1)
            {
            }
            column(No_Member;Members."No.")
            {
            }
            column(Name_Member;Members.Name)
            {
            }
            column(CompName;Company.Name)
            {
            }
            column(CompAddress;Company.Address)
            {
            }
            column(CompPic;Company.Picture)
            {
            }
            dataitem("Loan Guarantors and Security";"Loan Guarantors and Security")
            {
                CalcFields = "Outstanding Balance";
                DataItemLink = "Member No"=field("No.");
                RequestFilterFields = Substituted;
                column(ReportForNavId_4; 4)
                {
                }
                column(LoanNo_LoanGuarantors;"Loan Guarantors and Security"."Loan No")
                {
                }
                column(amtguaranteed;amtguaranteed)
                {
                }
                column(SACCOAccountNo_LoanGuarantors;"Loan Guarantors and Security"."Savings Account No./Member No.")
                {
                }
                column(Name_LoanGuarantors;"Loan Guarantors and Security".Name)
                {
                }
                column(LoanBalance_LoanGuarantors;"Loan Guarantors and Security"."Loan Balance")
                {
                }
                column(Shares_LoanGuarantors;"Loan Guarantors and Security"."Deposits/Shares")
                {
                }
                column(NoOfLoansGuaranteed_LoanGuarantors;"Loan Guarantors and Security"."No Of Loans Guaranteed")
                {
                }
                column(Substituted_LoanGuarantors;"Loan Guarantors and Security".Substituted)
                {
                }
                column(Date_LoanGuarantors;"Loan Guarantors and Security".Date)
                {
                }
                column(SharesRecovery_LoanGuarantors;"Loan Guarantors and Security"."Shares Recovery")
                {
                }
                column(NewUpload_LoanGuarantors;"Loan Guarantors and Security"."New Upload")
                {
                }
                column(AmountGuaranteed_LoanGuarantors;"Loan Guarantors and Security"."Amount Guaranteed")
                {
                }
                column(StaffPayrollNo_LoanGuarantors;"Loan Guarantors and Security"."Staff/Payroll No.")
                {
                }
                column(AccountNo_LoanGuarantors;"Loan Guarantors and Security"."Account No.")
                {
                }
                column(SelfGuarantee_LoanGuarantors;"Loan Guarantors and Security"."Self Guarantee")
                {
                }
                column(IDNo_LoanGuarantors;"Loan Guarantors and Security"."ID No.")
                {
                }
                column(OutstandingBalance_LoanGuarantors;"Loan Guarantors and Security"."Outstanding Balance")
                {
                }
                column(MemberGuaranteed_LoanGuarantors;"Loan Guarantors and Security"."Member Guaranteed")
                {
                }
                column(PercentageGuaranteed_LoanGuarantors;"Loan Guarantors and Security"."Percentage Guaranteed")
                {
                }
                column(TotalGuaranteed_LoanGuarantors;"Loan Guarantors and Security"."Total Guaranteed")
                {
                }
                column(AvailableShares_LoanGuarantors;"Loan Guarantors and Security"."Available Shares")
                {
                }
                column(Signature_LoanGuarantors;"Loan Guarantors and Security".Signature)
                {
                }
                column(MemberNo_LoanGuarantors;"Loan Guarantors and Security"."Member No")
                {
                }
                column(LoanType_LoanGuarantors;"Loan Guarantors and Security"."Loan Type")
                {
                }
                column(GuaranteedBalance_LoanGuarantors;"Loan Guarantors and Security"."Guaranteed Balance")
                {
                }
                column(LoaneeName_LoanGuarantors;"Loan Guarantors and Security"."Loanee Name")
                {
                }
                column(LoanType;"Loan Guarantors and Security"."Loan Type")
                {
                }
                column(lNAME;LOANEE)
                {
                }
                column(MemberNo;MemberNo)
                {
                }
                column(StaffNo;StaffNo)
                {
                }
                column(LoanPrdtName;LoanPrdtName)
                {
                }
                column(Rno;Rno)
                {
                }
                column(LnCategory;LnCategory)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Rno:=Rno+1;
                    LnCategory := '';
                    amtguaranteed:=0;
                    "Loan Guarantors and Security"."Deposits/Shares":=0;
                    if Loanss.Get("Loan Guarantors and Security"."Loan No") then begin
                    Loanss.CalcFields(Loanss."Outstanding Balance");
                    end;
                    if Loanss.Get("Loan Guarantors and Security"."Loan No") then begin
                    LOANEE:=Loanss."Member Name";
                    MemberNo:=Loanss."Member No.";
                    StaffNo:=Loanss."Staff No";
                    LnCategory := Format(Loanss."Loans Category-SASRA");
                    if Loanss.Posted=false then CurrReport.Skip;
                    amtguaranteed:=("Loan Guarantors and Security"."Outstanding Balance"*"Loan Guarantors and Security"."Amount Guaranteed")/Loanss."Approved Amount";
                    amtguaranteed:=ROUND(amtguaranteed);
                    end;
                    if "Loan Guarantors and Security"."Outstanding Balance"<=0 then CurrReport.Skip;
                end;
            }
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
        Company.Get;
        Company.CalcFields(Company.Picture);
    end;

    var
        Loanss: Record Loans;
        Cust: Record Members;
        Shares: Decimal;
        Cust2: Record Customer;
        LoanGaurantors: Record "Loan Guarantors and Security";
        LCount: Integer;
        A: Decimal;
        T: Decimal;
        LoanApps: Record Loans;
        Lamount: Decimal;
        LGBalance: Decimal;
        "Account No": Code[10];
        LOANEE: Text[80];
        MemberNo: Code[20];
        StaffNo: Code[20];
        LoanPrdtName: Text;
        PrdtFactory: Record "Product Factory";
        Rno: Integer;
        Company: Record "Company Information";
        LnCategory: Code[10];
        amtguaranteed: Decimal;
}
