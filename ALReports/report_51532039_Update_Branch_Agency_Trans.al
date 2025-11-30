#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532039 "Update Branch Agency Trans"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Branch Agency Trans.rdlc';
    Permissions = TableData "G/L Entry" = rimd;

    dataset
    {
        dataitem(GLEn; "G/L Entry")
        {
            //TODO  DataItemTableView = where("User ID"=filter('LAINISHA\AGENCYBANKING'),"Posting Date"=filter(>08;
            RequestFilterFields = "Document No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                BankLedgers.Reset;
                BankLedgers.SetRange("Document No.", GLEn."Document No.");
                BankLedgers.SetRange("Bank Account No.", 'TELL0016');
                if BankLedgers.FindFirst then begin
                    Bank.Get(BankLedgers."Bank Account No.");
                    GLEn."Global Dimension 1 Code" := Bank."Global Dimension 1 Code";//UserSetup."Global Dimension 1 Code";
                    GLEn.Modify;
                end else begin
                    GLEn."Global Dimension 1 Code" := 'HQ';//UserSetup."Global Dimension 1 Code";
                    GLEn.Modify;
                end;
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
        UserSetup: Record "User Setup";
        BankLedgers: Record "Bank Account Ledger Entry";
        Bank: Record "Bank Account";
}

