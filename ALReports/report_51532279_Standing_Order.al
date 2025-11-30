#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532279 "Standing Order"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Standing Order.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Standing Order Header";"Standing Order Header")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(No;"Standing Order Header"."No.")
            {
            }
            column(AccNo;"Standing Order Header"."Source Account No.")
            {
            }
            column(Name;"Standing Order Header"."Source Account Name")
            {
            }
            column(Amount;"Standing Order Header".Amount)
            {
            }
            column(EndDate;"Standing Order Header"."End Date")
            {
            }
            column(Status;"Standing Order Header".Status)
            {
            }
            column(Picture;Company.Picture)
            {
            }
            column(Address;Company.Address)
            {
            }
            column(Company_Name;Company.Name)
            {
            }
            dataitem("Standing Order Lines";"Standing Order Lines")
            {
                DataItemLink = "Document No."=field("No.");
                column(ReportForNavId_8; 8)
                {
                }
                column(Type;"Standing Order Lines"."Destination Account Type")
                {
                }
                column(DAcccNo;"Standing Order Lines"."Destination Account No.")
                {
                }
                column(DAmount;"Standing Order Lines".Amount)
                {
                }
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
        if Company.Get() then
          Company.CalcFields(Company.Picture);
    end;

    var
        Company: Record "Company Information";
}
