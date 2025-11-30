report 51532498 "Counter Advise Report"
{
    ApplicationArea = All;
    Caption = 'Counter Advise Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = '.alpackages/ReportLayouts/Counter Advise Report.rdl';


    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "No.";

            column(CompanyInformation_Name; CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation."Address 2")
            {
            }
            column(CompanyTelephone; CompanyInformation."Phone No.")
            {
            }
            column(No; "No.")
            {
            }
            column(Name; Name)
            {
            }
            column(EmployerCode; "Employer Code")
            {
            }
            // column(EmployerName; "Employer Name")
            // {
            // }
            column(IDNo; "ID No.")
            {
            }
            column(DateF; DateF)
            {

            }
            dataitem(Loans; Loans)
            {
                DataItemLink = "Member No." = field("No.");
                DataItemTableView = where("Outstanding Balance" = filter(> 0));


                column(RepaymentFrequencyCaption; RepaymentFrequencyCaption)
                {

                }
                column(RepaymentAmount; RepaymentAmount)
                {


                }
                column(Loan_Product_Type; "Loan Product Type")
                {

                }
                column(Loan_Product_Type_Name; "Loan Product Type Name")
                {

                }
                column(Loan_No_; "Loan No.")
                {

                }
                trigger OnAfterGetRecord()
                begin
                    isBiweekly := false;

                    // if Cust.Get("Employer Code") then
                    //     if Cust."Bi-Weekly" then begin
                    //         RepaymentFrequencyCaption := 'Bi-Weekly Repayment';
                    //         RepaymentAmount := "BiWkly Repayment";
                    begin
                        RepaymentFrequencyCaption := 'Monthly Repayment';
                        RepaymentAmount := Repayment;

                    end;
                end;
            }
            dataitem("Savings Accounts"; "Savings Accounts")
            {
                DataItemLink = "Member No." = field("No.");
                // DataItemTableView = where("Monthly Contribution" = filter(> 0));
                CalcFields = "Balance (LCY)";

                column(Monthly_Contribution; MonthlyContribution)
                {

                }
                column(Product_Type; "Product Type")
                {

                }
                column(Product_Name; "Product Name")
                {

                }
                column(No_; "No.")
                {

                }
                trigger OnAfterGetRecord()
                begin
                    GenSetUp.Get();
                    MonthlyContribution := 0;

                    if "Product Category" = "Product Category"::"Share Capital" then begin
                        // if "Balance (LCY)" >= GenSetUp."Share Capital Cap." then begin
                        //     CurrReport.Skip();
                        // end else begin
                        //     if (GenSetUp."Share Capital Cap." - "Balance (LCY)") < "Monthly Contribution" then
                        //         MonthlyContribution := GenSetUp."Share Capital Cap." - "Balance (LCY)"
                        //     else
                        //         MonthlyContribution := "Monthly Contribution"

                        // end;
                        // end else
                        //     MonthlyContribution := "Monthly Contribution";

                        if MonthlyContribution <= 0 then
                            CurrReport.Skip();

                        if "Product Category" = "Product Category"::"Registration Fee" then
                            if "Balance (LCY)" >= GenSetUp."Registration Fee" then
                                CurrReport.Skip();






                    end;

                end;

                trigger OnPreDataItem()
                begin
                    if RunDate = 0D then
                        RunDate := Today;

                    DateF := StrSubstNo('%1..%2', CalcDate('-CM', RunDate), CalcDate('CM', RunDate));



                end;
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {

                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    trigger OnPreReport()
    begin
        if CompanyInformation.Get then
            CompanyInformation.CalcFields(CompanyInformation.Picture);
    end;

    var
        DateF: Text;
        CompanyInformation: Record "Company Information";
        RepaymentFrequencyCaption: Text;
        RepaymentAmount, MonthlyContribution : Decimal;
        isBiweekly: Boolean;
        Cust: Record Customer;
        RunDate: Date;
        GenSetUp: Record "General Set-Up";


}
