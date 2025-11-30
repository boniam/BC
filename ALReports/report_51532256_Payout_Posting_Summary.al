#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532256 "Payout Posting Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Payout Posting Summary.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            CalcFields = "Tea Proceeds", "Balance at Date", Balance, "Net Change";
            DataItemTableView = where(Bills = const(false));
            column(ReportForNavId_1; 1)
            {
            }
            column(No_GLAccount; "G/L Account"."No.")
            {
            }
            column(Name_GLAccount; "G/L Account".Name)
            {
            }
            column(GlobalDimension1Code_GLAccount; "G/L Account"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_GLAccount; "G/L Account"."Global Dimension 2 Code")
            {
            }
            column(BalanceatDate_GLAccount; "G/L Account"."Balance at Date")
            {
            }
            column(NetChange_GLAccount; "G/L Account"."Net Change")
            {
            }
            column(Balance_GLAccount; "G/L Account".Balance)
            {
            }
            column(BudgetatDate_GLAccount; "G/L Account"."Budget at Date")
            {
            }
            column(TeaProceeds; TeaProceeds * -1)
            {
            }
            column(DocumentFilter; DocumentFilter)
            {
            }
            column(USERID; UserId)
            {
            }
            column(PageNo_Members; CurrReport.PageNo)
            {
            }
            column(Company_Name; Company.Name)
            {
            }
            column(Company_Address; Company.Address)
            {
            }
            column(Company_Picture; Company.Picture)
            {
            }

            trigger OnAfterGetRecord()
            begin
                TeaProceeds := 0;
                GLAccount.Reset;
                GLAccount.SetRange(GLAccount."No.", "G/L Account"."No.");
                GLAccount.SetFilter(GLAccount."Document Filter", DocumentFilter);
                if GLAccount.Find('-') then begin
                    GLAccount.CalcFields(GLAccount."Tea Proceeds");
                    if GLAccount."Tea Proceeds" <> 0 then begin
                        TeaProceeds := GLAccount."Tea Proceeds";
                    end;
                end;
                if TeaProceeds = 0 then CurrReport.Skip;
            end;

            trigger OnPreDataItem()
            begin
                if DocumentFilter = '' then
                    Error('Kindly Specify the document No');
                Company.Get();
                Company.CalcFields(Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(DocumentFilter; DocumentFilter)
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

    var
        TeaProceeds: Decimal;
        DocumentFilter: Code[100];
        GLAccount: Record "G/L Account";
        Company: Record "Company Information";
}
