#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532025 "Modify Dimensions"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Dimensions.rdlc';

    dataset
    {
        dataitem(BankAccountLedgerEntry2;"Bank Account Ledger Entry")
        {
            RequestFilterFields = "Document No.";
            column(ReportForNavId_4; 4)
            {
            }
            dataitem("G/LEntry";"G/L Entry")
            {
                DataItemLink = "Document No."=field("Document No.");
                column(ReportForNavId_1; 1)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    "G/LEntry"."Global Dimension 1 Code":= 'HQ';
                    "G/LEntry".Modify;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                BankAccountLedgerEntry2."Global Dimension 1 Code":= 'HQ';
                BankAccountLedgerEntry2.Modify;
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
}
