#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532254 "Loan Statement"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Statement.rdlc';

    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "No.";
            column(ReportForNavId_1; 1)
            {
            }
            column(CompanyInformation_Name; CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyAddress)
            {
            }
            column(CompanyTelephone; CompanyTelephone)
            {
            }
            column(CommunicationOnline; CommunicationOnline)
            {
            }
            column(No_Members; Members."No.")
            {
            }
            column(Name_Members; Members.Name)
            {
            }
            column(IDNumber_Members; Members."ID No.")
            {
            }
            column(MobilePhoneNo_Members; Members."Mobile Phone No")
            {
            }
            column(County_Members; Members.County)
            {
            }
            column(EMail_Members; Members."E-Mail")
            {
            }
            column(PayrollStaffNo_Members; Members."Payroll/Staff No./Farm No.")
            {
            }
            dataitem(CreditAccounts; Loans)
            {
                DataItemLink = "Member No." = field("No."), "Date Filter" = field("Date Filter");
                DataItemTableView = sorting("Loan No.");
                column(ReportForNavId_37; 37)
                {
                }
                column(No_CreditAccounts; CreditAccounts."Loan No.")
                {
                }
                column(Name_CreditAccounts; CreditAccounts."Loan Product Type")
                {
                }
                column(MemberNo_CreditAccounts; CreditAccounts."Member No.")
                {
                }
                column(CreditAccountName; CreditAccounts."Member Name")
                {
                }
                dataitem(CreditLedgerEntry; "Credit Ledger Entry")
                {
                    DataItemLink = "Customer No." = field("Member No."), "Posting Date" = field("Date Filter"), "Loan No" = field("Loan No.");
                    DataItemTableView = sorting("Customer No.", "Posting Date", "Currency Code") where(Reversed = filter(false));
                    column(ReportForNavId_32; 32)
                    {
                    }
                    column(MemberNo_CreditLedgerEntry; CreditLedgerEntry."Member No.")
                    {
                    }
                    column(CustomerNo_CreditLedgerEntry; CreditLedgerEntry."Customer No.")
                    {
                    }
                    column(PostingDate_CreditLedgerEntry; CreditLedgerEntry."Posting Date")
                    {
                    }
                    column(DocumentNo_CreditLedgerEntry; CreditLedgerEntry."Document No.")
                    {
                    }
                    column(Description_CreditLedgerEntry; CreditLedgerEntry.Description)
                    {
                    }
                    column(SASRAStatus; CreditLedgerEntry."SASRA Loan Status")
                    {
                    }
                    column(DebitAmountLCY_CreditLedgerEntry; CreditLedgerEntry."Debit Amount (LCY)")
                    {
                    }
                    column(CreditAmountLCY_CreditLedgerEntry; CreditLedgerEntry."Credit Amount (LCY)")
                    {
                    }
                    column(AmountLCY_CreditLedgerEntry; CreditLedgerEntry."Amount (LCY)")
                    {
                    }
                    column(CreditAccountRunBal; CreditAccountRunBal)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin

                        CreditAccountRunBal += CreditLedgerEntry."Amount (LCY)";
                    end;

                    trigger OnPreDataItem()
                    begin
                        CreditAccountRunBal := 0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if (StartDate <> 0D) and (EndDate <> 0D) then begin
                        CreditAccounts.SetRange(CreditAccounts."Date Filter", 0D, CalcDate('-1D', StartDate));
                        CreditAccounts.CalcFields(CreditAccounts."Outstanding Balance");//."Balance (LCY)");
                        BalanceBF := CreditAccounts."Outstanding Balance";//"Balance (LCY)";

                        CreditAccounts.SetRange(CreditAccounts."Date Filter", StartDate, EndDate);
                        CreditAccountName := CreditAccounts."Loan Product Type"/*."Product Type"*/ + '-' + CreditAccounts."Loan Product Type Name"/*."Product Name"*/;

                        CreditAccountRunBal := BalanceBF;
                    end else
                        CreditAccountRunBal := 0;

                end;

                trigger OnPreDataItem()
                begin
                    CreditAccountName := '';
                    BalanceBF := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if StartDate = 0D then StartDate := 20900101D;
                if EndDate = 0D then EndDate := Today;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Date Filter")
                {
                    field("Start Date:"; StartDate)
                    {
                        ApplicationArea = All;
                    }
                    field("End Date:"; EndDate)
                    {
                        ApplicationArea = All;
                    }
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

    trigger OnPreReport()
    begin
        if CompanyInformation.Get then
            CompanyInformation.CalcFields(CompanyInformation.Picture);
        CompanyAddress := CompanyInformation.Address + ' -Post Code: ' + CompanyInformation."Post Code" + ' -City:' + CompanyInformation.City + ' Region: ' + CompanyInformation."Country/Region Code";
        CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No." + ' -Office Tel: ' + CompanyInformation."Phone No. 2";
        CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail" + '- Website: ' + CompanyInformation."Home Page";
    end;

    var
        BalanceBF: Decimal;
        SavingsAccountName: Text;
        SavingsAccountRunBal: Decimal;
        CreditAccountName: Text;
        CreditAccountRunBal: Decimal;
        CompanyInformation: Record "Company Information";
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        StartDate: Date;
        EndDate: Date;
}
