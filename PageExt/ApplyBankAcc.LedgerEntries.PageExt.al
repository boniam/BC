#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532210 pageextension70000082 extends "Apply Bank Acc. Ledger Entries"
{
    layout
    {
        //     modify("Statement Status")
        //     {
        //         Visible = false;
        //     }
        //     modify("Statement No.")
        //     {
        //         Visible = false;
        //     }
        //     modify("Statement Line No.")
        //     {
        //         Visible = false;
        //     }
        //     addafter("Document No.")
        //     {
        //         field("Entry No."; Rec."Entry No.")
        //         {
        //             ApplicationArea = All;
        //             Editable = false;
        //         }
        //         field("Statement Status"; Rec."Statement Status")
        //         {
        //             ApplicationArea = All;
        //             Editable = false;
        //         }
        //         field("Statement No."; Rec."Statement No.")
        //         {
        //             ApplicationArea = All;
        //             Editable = false;
        //         }
        //         field("Statement Line No."; Rec."Statement Line No.")
        //         {
        //             ApplicationArea = All;
        //             Editable = false;
        //         }
        //         field("External Document No."; Rec."External Document No.")
        //         {
        //             ApplicationArea = All;
        //             Editable = false;
        //         }
        //     }
        //     addafter(Positive)
        //     {
        //         field(Reversed; Rec.Reversed)
        //         {
        //             ApplicationArea = All;
        //         }
        //     }
        //     addafter("Global Dimension 2 Code")
        //     {
        //         field("Statement Difference"; "Statement Difference")
        //         {
        //             ApplicationArea = All;
        //             Editable = false;
        //         }
        //     }
        // }


        //Unsupported feature: Code Modification on "CalcBalance(PROCEDURE 4)".

        //procedure CalcBalance();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF BankAccount.GET("Bank Account No.") THEN BEGIN
          BankAccount.CALCFIELDS(Balance,"Total on Checks");
          Balance := BankAccount.Balance;
          CheckBalance := BankAccount."Total on Checks";
          BalanceToReconcile := CalcBalanceToReconcile;
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
          BalanceToReconcile := Balance - CheckBalance;
        END;
        */
        //end;
    }
    procedure SetDateFilter(StatementDate: Date)
    begin
        Rec.SetFilter(Rec."Posting Date", '<=%1', StatementDate);
        CurrPage.Update;
    end;
}
