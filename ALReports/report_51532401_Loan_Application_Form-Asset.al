#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532401 "Loan Application Form-Asset"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Application Form-Asset.rdlc';

    dataset
    {
        dataitem(Loans;Loans)
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(CName;CI.Name)
            {
            }
            column(CAddress;CI.Address)
            {
            }
            column(CMail;CI."E-Mail")
            {
            }
            column(CPic;CI.Picture)
            {
            }
            column(LoanNo_Loans;Loans."Loan No.")
            {
            }
            column(ApplicationDate_Loans;Loans."Application Date")
            {
            }
            column(LoanProductType_Loans;Loans."Loan Product Type")
            {
            }
            column(LoanProductTypeName_Loans;Loans."Loan Product Type Name")
            {
            }
            column(MemberNo_Loans;Loans."Member No.")
            {
            }
            column(MemberName_Loans;Loans."Member Name")
            {
            }
            column(Interest_Loans;Loans.Interest)
            {
            }
            column(Installments_Loans;Loans.Installments)
            {
            }
            column(DisbursementDate_Loans;Loans."Disbursement Date")
            {
            }
            column(Repayment_Loans;Loans.Repayment)
            {
            }
            column(AmountToDisburse_Loans;Loans."Amount To Disburse")
            {
            }
            column(NumberText_1_;NumberText[1])
            {
            }
            dataitem("Loan Guarantors and Security";"Loan Guarantors and Security")
            {
                DataItemLink = "Loan No"=field("Loan No.");
                column(ReportForNavId_10; 10)
                {
                }
                column(LoanNo_LoanGuarantorsandSecurity;"Loan Guarantors and Security"."Loan No")
                {
                }
                column(SavingsAccountNoMemberNo_LoanGuarantorsandSecurity;"Loan Guarantors and Security"."Savings Account No./Member No.")
                {
                }
                column(Name_LoanGuarantorsandSecurity;"Loan Guarantors and Security".Name)
                {
                }
                column(DepositsShares_LoanGuarantorsandSecurity;"Loan Guarantors and Security"."Deposits/Shares")
                {
                }
                column(Date_LoanGuarantorsandSecurity;"Loan Guarantors and Security".Date)
                {
                }
                column(IDNo_LoanGuarantorsandSecurity;"Loan Guarantors and Security"."ID No.")
                {
                }
                column(GuarantorType_LoanGuarantorsandSecurity;"Loan Guarantors and Security"."Guarantor Type")
                {
                }
                column(AmountGuaranteed_LoanGuarantorsandSecurity;"Loan Guarantors and Security"."Amount Guaranteed")
                {
                }
                column(StaffPayrollNo_LoanGuarantorsandSecurity;"Loan Guarantors and Security"."Staff/Payroll No.")
                {
                }
                column(MPhone;MPhone)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Member.Reset;
                    Member.SetRange("No.","Loan Guarantors and Security"."Member No");
                    if Member.FindFirst then MPhone:= Member."Mobile Phone No";
                end;
            }
            dataitem(Members;Members)
            {
                DataItemLink = "No."=field("Member No.");
                column(ReportForNavId_23; 23)
                {
                }
                column(IDNo_Members;Members."ID No.")
                {
                }
                column(MobilePhoneNo_Members;Members."Mobile Phone No")
                {
                }
                column(CurrentAddress_Members;Members."Current Address")
                {
                }
                column(HomeAddress_Members;Members."Home Address")
                {
                }
                column(City_Members;Members.City)
                {
                }
                column(PayrollStaffNoFarmNo_Members;Members."Payroll/Staff No./Farm No.")
                {
                }
                column(PostCode_Members;Members."Post Code")
                {
                }
                column(Contact_Members;Members.Contact)
                {
                }
                column(PhoneNo_Members;Members."Phone No.")
                {
                }
                column(EMail_Members;Members."E-Mail")
                {
                }
                column(PINNumber_Members;Members."P.I.N Number")
                {
                }
            }
            dataitem(ApplicatLoans;Loans)
            {
                DataItemLink = "Member No."=field("Member No.");
                DataItemTableView = where(Posted=const(true),"Outstanding Balance"=filter(>0));
                column(ReportForNavId_40; 40)
                {
                }
                column(LoanNo_ApplicatLoans;ApplicatLoans."Loan No.")
                {
                }
                column(LoanProductType_ApplicatLoans;ApplicatLoans."Loan Product Type")
                {
                }
                column(ApprovedAmount_ApplicatLoans;ApplicatLoans."Approved Amount")
                {
                }
                column(DisbursementDate_ApplicatLoans;ApplicatLoans."Disbursement Date")
                {
                }
                column(OutstandingBalance_ApplicatLoans;ApplicatLoans."Outstanding Balance")
                {
                }
                column(Installments_ApplicatLoans;ApplicatLoans.Installments)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                Amount:= Loans."Approved Amount";
                CheckReport.InitTextVariable();
                CheckReport.FormatNoText(NumberText,Amount,'');
            end;

            trigger OnPreDataItem()
            begin
                Amount:= 0;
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
        CI.Get;
        CI.CalcFields(Picture);
    end;

    var
        CI: Record "Company Information";
        CheckReport: Report Check;
        Amount: Decimal;
        NumberText: array [2] of Text[80];
        MPhone: Text[20];
        Member: Record Members;
}
