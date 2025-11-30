#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532296 "Board Payment Voucher"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Board Payment Voucher.rdlc';

    dataset
    {
        dataitem("Company Information";"Company Information")
        {
            DataItemTableView = sorting("Primary Key");
            column(ReportForNavId_4; 4)
            {
            }
            column(Name_CompanyInformation;"Company Information".Name)
            {
            }
            column(Address_CompanyInformation;"Company Information".Address)
            {
            }
            column(Picture_CompanyInformation;"Company Information".Picture)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Company Information".CalcFields("Company Information".Picture);
            end;
        }
        dataitem("Payments Header Board";"Payments Header Board")
        {
            column(ReportForNavId_1000000000; 1000000000)
            {
            }
            column(cOMPnAME;COMPANYNAME)
            {
            }
            column(Remarks;"Payments Header Board".Remarks)
            {
            }
            column(Amount;"Payments Header Board".Amount)
            {
            }
            column(TransNo;"Payments Header Board"."Transaction No.")
            {
            }
            column(TransDate;Format("Payments Header Board"."Transaction Date" ,0,4))
            {
            }
            column(UserID;"Payments Header Board"."User ID")
            {
            }
            column(Time;"Payments Header Board"."Transaction Time")
            {
            }
            column(PaymentType_PaymentsHeaderBoard;Format("Payments Header Board"."Payment Type") + ' Payment')
            {
            }
            dataitem("Payment Line Board";"Payment Line Board")
            {
                DataItemLink = "Document No"=field("Transaction No.");
                DataItemTableView = sorting("Member No.");
                column(ReportForNavId_1000000001; 1000000001)
                {
                }
                column(DocNo;"Payment Line Board"."Document No")
                {
                }
                column(PaymentType;"Payment Line Board"."Payment Types")
                {
                }
                column(MName;"Payment Line Board"."Member Name")
                {
                }
                column(Description;"Payment Line Board".Description)
                {
                }
                column(AmountLines;"Payment Line Board".Amount)
                {
                }
                column(Activity;"Payment Line Board"."Shortcut Dimension 1 Code")
                {
                }
                column(Branch;"Payment Line Board"."Shortcut Dimension 2 Code")
                {
                }
                column(EXTDOC;"Payment Line Board"."External DOC No")
                {
                }
                column(Payee;Payee)
                {
                }
                column(net;"Payment Line Board".Amount-Payee)
                {
                }
                column(MemberNo_PaymentLineBoard;"Payment Line Board"."Member No.")
                {
                }
                column(StaffNo_PaymentLineBoard;"Payment Line Board"."Staff No.")
                {
                }
                column(PaymentTypes_PaymentLineBoard;"Payment Line Board"."Payment Types")
                {
                }
                column(DailyRateAmount_PaymentLineBoard;"Payment Line Board"."Daily Rate(Amount)")
                {
                }
                column(NoofDays_PaymentLineBoard;"Payment Line Board"."No of Days")
                {
                }
                column(NetAmount_PaymentLineBoard;"Payment Line Board"."Net Amount")
                {
                }
                column(LineNo_PaymentLineBoard;"Payment Line Board"."Line No")
                {
                }
                column(PerDiemRate;PerDiemRate)
                {
                }
                column(PerDiemDays;PerDiemDays)
                {
                }
                column(PerDiemNet;PerDiemNet)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    /*
                    Payee:=0;
                    Payee:=ROUND((Amount-"Perdiem Amount")*3/10);
                    */
                    PerDiemDays := 0;
                    PerDiemNet := 0;
                    PerDiemRate := 0;
                    if ("Payment Line Board"."Payment Types" = 'PER DIEM')then// OR ("Payment Line Board"."Payment Types" = 'PERDIEM')  THEN
                    begin
                      PerDiemDays := "Payment Line Board"."No of Days";
                      PerDiemNet := "Payment Line Board"."Net Amount";
                      PerDiemRate := "Payment Line Board"."Daily Rate(Amount)";
                      "Payment Line Board"."Net Amount" := 0;
                    end;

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

    var
        Payee: Decimal;
        PerDiemRate: Decimal;
        PerDiemDays: Integer;
        PerDiemNet: Decimal;
}
