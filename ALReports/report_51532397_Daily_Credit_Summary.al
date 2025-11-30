#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532397 "Daily Credit Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Daily Credit Summary.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans; "Credit Ledger Entry")
        {
            DataItemTableView = where("Transaction Type" = const(Loan));
            column(ReportForNavId_12; 12)
            {
            }
            column(PostingDate_Loans; Loans."Posting Date")
            {
            }
            column(Amount_Loans; Loans.Amount)
            {
            }
            column(LoanType_Loans; Loans."Loan Type")
            {
            }
            column(LoansIssued; LoansIssued)
            {
            }
            dataitem(ProductLoans; "Product Factory")
            {
                DataItemLink = "Product ID" = field("Loan Type");
                column(ReportForNavId_19; 19)
                {
                }
                column(ProductDescription_ProductLoans; ProductLoans."Product Description")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                LoansIssued := 0;
                LoansIssued += Loans.Amount;
            end;

            trigger OnPreDataItem()
            begin
                Loans.SetRange("Posting Date", PostingDate);
            end;
        }
        dataitem("Loan Repayed"; "Credit Ledger Entry")
        {
            DataItemTableView = where("Transaction Type" = const(Repayment), Amount = filter(<> 0));
            column(ReportForNavId_2; 2)
            {
            }
            column(LoanType_LoanRepayed; "Loan Repayed"."Loan Type")
            {
            }
            column(PostingDate_LoanRepayed; "Loan Repayed"."Posting Date")
            {
            }
            column(DocumentNo_LoanRepayed; "Loan Repayed"."Document No.")
            {
            }
            column(Amount_LoanRepayed; "Loan Repayed".Amount)
            {
            }
            column(ProductName; ProductName)
            {
            }
            dataitem(ProductFRepay; "Product Factory")
            {
                DataItemLink = "Product ID" = field("Loan Type");
                column(ReportForNavId_11; 11)
                {
                }
                column(ProductDescription_ProductFRepay; ProductFRepay."Product Description")
                {
                }
            }

            trigger OnPreDataItem()
            begin
                "Loan Repayed".SetRange("Posting Date", PostingDate);

                if "Loan Repayed"."Loan Type" = '' then CurrReport.Skip;

                ProductName := '';
                if ProductFactory.Get("Loan Repayed"."Loan Type") then
                    ProductName := ProductFactory."Product Description"
            end;
        }
        dataitem(LoanRepayedInterest; "Credit Ledger Entry")
        {
            DataItemTableView = where("Transaction Type" = const("Interest Paid"));
            column(ReportForNavId_15; 15)
            {
            }
            column(Amount_LoanRepayedInterest; LoanRepayedInterest.Amount)
            {
            }
            column(PostingDate_LoanRepayedInterest; LoanRepayedInterest."Posting Date")
            {
            }
            column(LoanType_LoanRepayedInterest; LoanRepayedInterest."Loan Type")
            {
            }
            dataitem("Product Factory"; "Product Factory")
            {
                DataItemLink = "Product ID" = field("Loan Type");
                column(ReportForNavId_9; 9)
                {
                }
                column(ProductDescription_ProductFactory; "Product Factory"."Product Description")
                {
                }
            }

            trigger OnPreDataItem()
            begin
                LoanRepayedInterest.SetRange("Posting Date", PostingDate);
            end;
        }
        dataitem(LoansBF; Loans)
        {
            CalcFields = "Outstanding Balance";
            DataItemTableView = where(Posted = const(true));
            column(ReportForNavId_21; 21)
            {
            }
            column(BalanceBF; BalanceBF)
            {
            }
            column(NoLoans; NoLoans)
            {
            }
            column(DateFilter_LoansBF; LoansBF."Date Filter")
            {
            }
            dataitem(ProductFactLoans; "Product Factory")
            {
                DataItemLink = "Product ID" = field("Loan Product Type");
                column(ReportForNavId_23; 23)
                {
                }
                column(ProductID_ProductFactLoans; ProductFactLoans."Product ID")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                BalanceBF := 0;

                BalanceBF += LoansBF."Outstanding Balance";
            end;

            trigger OnPreDataItem()
            begin
                PostingDate := CalcDate('-1D', PostingDate);
                LoansBF.SetFilter(LoansBF."Date Filter", '..%1', PostingDate);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Posting Date"; PostingDate)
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

    trigger OnPreReport()
    begin
        if PostingDate = 0D then PostingDate := Today;
        if LoansBF."Date Filter" = 0D then LoansBF."Date Filter" := PostingDate;
    end;

    var
        ProductName: Text[200];
        ProductFactory: Record "Product Factory";
        PostingDate: Date;
        BalanceBF: Decimal;
        LoansIssued: Decimal;
        NoLoans: Integer;
}
