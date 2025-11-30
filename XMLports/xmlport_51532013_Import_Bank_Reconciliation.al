#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532013 "Import Bank Reconciliation"
{
    Direction = Import;
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Bank Acc. Reconciliation Line";"Bank Acc. Reconciliation Line")
            {
                XmlName = 'BankRec';
                fieldelement(DocNo;"Bank Acc. Reconciliation Line"."Document No.")
                {
                }
                fieldelement(Date;"Bank Acc. Reconciliation Line"."Transaction Date")
                {
                }
                fieldelement(Description;"Bank Acc. Reconciliation Line".Description)
                {
                }
                fieldelement(Amount;"Bank Acc. Reconciliation Line".Difference)
                {
                }
                fieldelement(CheckNo;"Bank Acc. Reconciliation Line"."Check No.")
                {
                }

                trigger OnBeforeInsertRecord()
                begin
                    "Bank Acc. Reconciliation Line"."Bank Account No." := BankAccountRec."Bank Account No.";
                    "Bank Acc. Reconciliation Line"."Statement No." := BankAccountRec."Statement No.";
                    "Bank Acc. Reconciliation Line"."Statement Line No." := LastLineNo;

                    LastLineNo += 1;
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

    var
        LastLineNo: Integer;
        BankAccountRec: Record "Bank Acc. Reconciliation";
        BankAccountRecLine: Record "Bank Acc. Reconciliation Line";


    procedure GetBankStatement(BankCode: Code[20];BankStatementNo: Code[20])
    begin
        BankAccountRec.Get(0,BankCode,BankStatementNo);

        BankAccountRecLine.Reset;
        BankAccountRecLine.SetRange("Bank Account No.",BankAccountRec."Bank Account No.");
        BankAccountRecLine.SetRange("Statement No.",BankAccountRec."Statement No.");
        if BankAccountRecLine.FindLast then
          LastLineNo += BankAccountRecLine."Statement Line No."
        else
          LastLineNo := 1;
    end;
}
