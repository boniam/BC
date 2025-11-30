#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532382 "Transaction Log Transfer"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Transaction Log Transfer.rdlc';

    dataset
    {
        dataitem("Account Transfer Header";"Account Transfer Header")
        {
            DataItemTableView = where(Posted=filter(true));
            RequestFilterFields = "Created By",No;
            column(ReportForNavId_1; 1)
            {
            }
            column(No_AccountTransferHeader;"Account Transfer Header".No)
            {
            }
            column(TransactionDate_AccountTransferHeader;"Account Transfer Header"."Transaction Date")
            {
            }
            column(TransactionType_AccountTransferHeader;"Account Transfer Header"."Transaction Type")
            {
            }
            column(Posted_AccountTransferHeader;"Account Transfer Header".Posted)
            {
            }
            column(NoSeries_AccountTransferHeader;"Account Transfer Header"."No. Series")
            {
            }
            column(ResponsibilityCenter_AccountTransferHeader;"Account Transfer Header"."Responsibility Center")
            {
            }
            column(Remarks_AccountTransferHeader;"Account Transfer Header".Remarks)
            {
            }
            column(Status_AccountTransferHeader;"Account Transfer Header".Status)
            {
            }
            column(CreatedBy_AccountTransferHeader;"Account Transfer Header"."Created By")
            {
            }
            column(TransactionTime_AccountTransferHeader;"Account Transfer Header"."Transaction Time")
            {
            }
            column(GlobalDimension1Code_AccountTransferHeader;"Account Transfer Header"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_AccountTransferHeader;"Account Transfer Header"."Global Dimension 2 Code")
            {
            }
            column(TotalDebits_AccountTransferHeader;"Account Transfer Header"."Total Debits")
            {
            }
            column(TotalCredits_AccountTransferHeader;"Account Transfer Header"."Total Credits")
            {
            }
            column(MemberNo_AccountTransferHeader;"Account Transfer Header"."Member No")
            {
            }
            column(TransferType_AccountTransferHeader;"Account Transfer Header"."Transfer Type")
            {
            }
            column(CName;CompanyInformation.Name)
            {
            }
            column(CPic;CompanyInformation.Picture)
            {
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
        CompanyInformation.Get;
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
}
