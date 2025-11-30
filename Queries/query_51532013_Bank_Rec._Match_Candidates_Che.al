#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Query 51532013 "Bank Rec. Match Candidates Che"
{
    Caption = 'Bank Rec. Match Candidates';

    elements
    {
        dataitem(Bank_Acc_Reconciliation_Line; "Bank Acc. Reconciliation Line")
        {
            //TODO  DataItemTableFilter = Difference=filter(<>0),Type=filter(="Bank Account Ledger Entry");
            column(Stat_BankAccNo; "Bank Account No.")
            {
            }
            column(Stat_StatNo; "Statement No.")
            {
            }
            column(Stat_StatLineNo; "Statement Line No.")
            {
            }
            column(Stat_TransDate; "Transaction Date")
            {
            }
            column(Stat_Difference; Difference)
            {
            }
            column(Stat_CheckNo; "Check No.")
            {
            }
            column(Stat_DocNo; "Document No.")
            {
            }
            dataitem(Bank_Account_Ledger_Entry; "Bank Account Ledger Entry")
            {
                DataItemLink = "Bank Account No." = Bank_Acc_Reconciliation_Line."Bank Account No.", Amount = Bank_Acc_Reconciliation_Line.Difference, "External Document No." = Bank_Acc_Reconciliation_Line."Check No.";
                DataItemTableFilter = "Remaining Amount" = filter(<> 0), Open = const(true), "Statement Status" = filter(Open), Reversed = const(false);
                column(Bank_EntryNo; "Entry No.")
                {
                }
                column(Bank_BankAccNo; "Bank Account No.")
                {
                }
                column(Bank_PostingDate; "Posting Date")
                {
                }
                column(Bank_DocNo; "Document No.")
                {
                }
                column(Bank_RemainingAmnt; "Remaining Amount")
                {
                }
                column(Bank_ExtDocNo; "External Document No.")
                {
                }
                column(Bank_Reversed; Reversed)
                {
                }
            }
        }
    }
}
