#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532423 "Gen.Int-Performing Loans"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Gen.Int-Performing Loans.rdlc';

    dataset
    {
        dataitem(Loans; Loans)
        {
            DataItemTableView = where("Loans Category-SASRA" = const(Perfoming), "Outstanding Balance" = filter(> 0), Posted = const(true));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            var
                RunPeriodicTrans: Codeunit "Journal Posting";
            begin
                if PFactory.Get(Loans."Loan Product Type") then
                    ProductIntAc := PFactory."Loan Interest Account [G/L]";
                ProductSuspIntAc := PFactory."Suspend Interest Account [G/L]";
                TotalInt := 0;

                SuspInterest.Reset;
                SuspInterest.SetRange("Loan No.", Loans."Loan No.");
                SuspInterest.SetRange("Transferred to income Ac", false);
                if SuspInterest.Find('-') then begin
                    SuspInterest.CalcSums("Interest Amount");
                    TotalInt := SuspInterest."Interest Amount";
                    RunPeriodicTrans.InsertIntoInterestLines(DocNo, Loans."Member No.", Loans."Loan No.",
                    Loans."Loan Product Type", ProductIntAc, 0, UserId, Today, Loans."Global Dimension 1 Code",
                    Loans."Global Dimension 2 Code", TotalInt, Today, ProductSuspIntAc);
                end;
            end;

            trigger OnPreDataItem()
            begin
                if DocNo = '' then Error(ErrorOnMissingDocNo);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(DocNo; DocNo)
                {
                    ApplicationArea = All;
                    Caption = 'No.';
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
        SuspInterest: Record "Suspended Interest Accounts";
        DocNo: Code[80];
        ErrorOnMissingDocNo: label 'Document No. is Blank.';
        TotalInt: Decimal;
        ProductIntAc: Code[100];
        PFactory: Record "Product Factory";
        ProductSuspIntAc: Code[100];
}
