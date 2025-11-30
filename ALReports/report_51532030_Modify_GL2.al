#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532030 "Modify GL2"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify GL2.rdlc';
    Permissions = TableData "G/L Entry"=rimd;

    dataset
    {
        dataitem("Bank Account Ledger Entry";"Bank Account Ledger Entry")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GLEntry.Reset;
                GLEntry.SetRange("Source No.","Bank Account Ledger Entry"."Bank Account No.");
                GLEntry.SetRange("Entry No.","Bank Account Ledger Entry"."Entry No.");
                GLEntry.SetRange("Transaction No.","Bank Account Ledger Entry"."Transaction No.");
                if GLEntry.Find('-') then begin
                  repeat
                   // ERROR('stop');
                 if  "Bank Account Ledger Entry"."Bank Account No."='BIMP0016' then GLEntry."Global Dimension 1 Code":='CIAGIINI';//"Bank Account Ledger Entry"."Global Dimension 1 Code";
                 if  "Bank Account Ledger Entry"."Bank Account No."='BIMP0013' then GLEntry."Global Dimension 1 Code":='HQ';
                  GLEntry.Modify;
                  until GLEntry.Next=0;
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
        GLEntry: Record "G/L Entry";
}
