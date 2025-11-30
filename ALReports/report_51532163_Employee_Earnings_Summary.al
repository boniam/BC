#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532163 "Employee Earnings Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Employee Earnings Summary.rdlc';

    dataset
    {
        dataitem("prTransaction Codes"; "prTransaction Codes")
        {
            //TODO  DataItemTableView = sorting(Field215, Field216) where("Transaction Type" = const(Income));
            RequestFilterFields = "Employee Code Filter", "Current Month Filter";
            column(ReportForNavId_6955; 6955)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(USERID; UserId)
            {
            }
            column(GETFILTERS; "prTransaction Codes".GetFilters)
            {
            }
            column(CompanyInfo_Picture; CompanyInfo.Picture)
            {
            }
            column(prTransaction_Codes__GETFILTER__Employee_Code_Filter__; "prTransaction Codes".GetFilter("Employee Code Filter"))
            {
            }
            column(EmployeeName; EmployeeName)
            {
            }
            column(prTransaction_Codes__Transaction_Name_; "prTransaction Codes"."Transaction Name")
            {
            }
            column(prTransaction_Codes__Transaction_Code_; "prTransaction Codes"."Transaction Code")
            {
            }
            column(prTransaction_Codes__Curr__Amount_; "prTransaction Codes"."Curr. Amount")
            {
            }
            column(prTransaction_Codes__Curr__Amount__Control1102755010; "prTransaction Codes"."Curr. Amount")
            {
            }
            column(Employee_Earnings_SummaryCaption; Employee_Earnings_SummaryCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(CodeCaption; CodeCaptionLbl)
            {
            }
            column(DescriptionCaption; DescriptionCaptionLbl)
            {
            }
            column(AmountCaption; AmountCaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin

                //IF "prTransaction Codes"."Non-Transactional" = TRUE THEN BEGIN
                if ("prTransaction Codes"."Transaction Code" <> 'BPAY') and
                   ("prTransaction Codes"."Transaction Code" <> 'PAYE') and
                   ("prTransaction Codes"."Transaction Code" <> 'NHF') then
                    CurrReport.Skip;

                //END;
            end;

            trigger OnPreDataItem()
            begin
                if "prTransaction Codes".GetFilter("prTransaction Codes"."Employee Code Filter") = '' then
                    Error('You must specify Employee Code Filter.');

                EmployeeName := '';
                if HREmployee.Get("prTransaction Codes".GetFilter("prTransaction Codes"."Employee Code Filter")) then
                    EmployeeName := HREmployee."First Name" + ' ' + HREmployee."Middle Name" + ' ' + HREmployee."Last Name";
                //SETFILTER("Previous Month Filter",FORMAT(CALCDATE('-1M',SelectedPeriod)));
                //CurrReport.CREATETOTALS(DebitAmount,CreditAmount);

                if CompanyInfo.Get() then
                    CompanyInfo.CalcFields(CompanyInfo.Picture);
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

    var
        TotalFor: label 'Total for ';
        SelectedPeriod: Date;
        DebitAmount: Decimal;
        CreditAmount: Decimal;
        RDebitAmount: Decimal;
        RCreditAmount: Decimal;
        HREmployee: Record "HR Employees";
        EmployeeName: Text[300];
        CompanyInfo: Record "Company Information";
        Employee_Earnings_SummaryCaptionLbl: label 'Employee Earnings Summary';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        CodeCaptionLbl: label 'Code';
        DescriptionCaptionLbl: label 'Description';
        AmountCaptionLbl: label 'Amount';
}
