#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532419 "Account  Transfer Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Account  Transfer Report.rdlc';

    dataset
    {
        dataitem("Account Transfer Header";"Account Transfer Header")
        {
            DataItemTableView = where(Posted=filter(true));
            RequestFilterFields = No,"Member No";
            column(ReportForNavId_1; 1)
            {
            }
            column(CName;Company.Name)
            {
            }
            column(CAddress;Company.Address)
            {
            }
            column(CPhone;Company."Phone No.")
            {
            }
            column(CPicture;Company.Picture)
            {
            }
            column(HNo;"Account Transfer Header".No)
            {
            }
            column(Type;"Account Transfer Header"."Transfer Type")
            {
            }
            column(UseId;"Account Transfer Header"."Created By")
            {
            }
            dataitem("Account Transfer Source";"Account Transfer Source")
            {
                DataItemLink = "No."=field(No);
                column(ReportForNavId_5; 5)
                {
                }
                column(SourceAcc;"Account Transfer Source"."Source Account No.")
                {
                }
                column(SourceAccName;"Account Transfer Source"."Source Account Name")
                {
                }
                column(SourceTransactionType;"Account Transfer Source"."Source Transaction Type")
                {
                }
                column(SourceLoanNo;"Account Transfer Source"."Source Loan No.")
                {
                }
                column(SourceAccType;"Account Transfer Source"."Source Account Type")
                {
                }
                column(SourceProduct;"Account Transfer Source"."Product Code")
                {
                }
                column(SourceAmount;"Account Transfer Source"."Source Amount")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if "Account Transfer Source"."Source Amount"=0 then
                      CurrReport.Skip;
                end;
            }
            dataitem("Account Transfer Destination";"Account Transfer Destination")
            {
                DataItemLink = "No."=field(No);
                column(ReportForNavId_13; 13)
                {
                }
                column(DestinationAcc;"Account Transfer Destination"."Destination Account No.")
                {
                }
                column(DestinationLoanNo;"Account Transfer Destination"."Destination Loan No.")
                {
                }
                column(DestinationAccType;"Account Transfer Destination"."Destination Account Type")
                {
                }
                column(DesinationTransactionType;"Account Transfer Destination"."Destination Transaction Type")
                {
                }
                column(DestinationAccName;"Account Transfer Destination"."Destination Account Name")
                {
                }
                column(DestinationAmount;"Account Transfer Destination"."Destination Amount")
                {
                }
                column(DestinationProduct;"Account Transfer Destination"."Product Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if "Account Transfer Destination"."Destination Amount"=0 then
                      CurrReport.Skip;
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
        Company: Record "Company Information";
}
