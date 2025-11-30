#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532071 tableextension70000041 extends "Bank Acc. Reconciliation Line"
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Check No."(Field 14)".


        //Unsupported feature: Property Modification (Data type) on ""Related-Party Name"(Field 15)".

        modify("Data Exch. Entry No.")
        {

            //Unsupported feature: Property Modification (Name) on ""Data Exch. Entry No."(Field 17)".

            Caption = 'Posting Exch. Entry No.';
        }
        modify("Data Exch. Line No.")
        {

            //Unsupported feature: Property Modification (Name) on ""Data Exch. Line No."(Field 18)".

            Caption = 'Posting Exch. Line No.';
        }

        //Unsupported feature: Property Modification (Data type) on ""Related-Party Bank Acc. No."(Field 24)".

        field(50000; Reconciled; Boolean)
        {

            trigger OnValidate()
            begin
                //check if the type of entry that the user has selected is difference
                if Rec.Type = Rec.Type::Difference then begin
                    Error('Differences cannot be reconciled');
                end;
            end;
        }
        field(50001; Imported; Boolean)
        {
        }
        field(50053; "Payer Information"; Text[50])
        {
            Description = 'BREC2015';
        }
        field(50054; "Transaction Information"; Text[100])
        {
            Description = 'BREC2015';
        }
        field(50055; "Debit Amount"; Decimal)
        {
            Description = 'BREC2015';
        }
        field(50056; "Credit Amount"; Decimal)
        {
            Description = 'BREC2015';
        }
        field(50057; "Date Cleared"; Date)
        {
            Description = 'BREC2015';
        }
        field(50058; Suggested; Boolean)
        {
            Description = 'To separate Suggested from typed in should not modify suggested';
        }
        field(50059; "External Document No"; Code[50])
        {
        }
        field(50060; "Type"; Option)
        {
            OptionMembers = Payment,Deposit,Difference;
            Caption = 'Type of Entry';
        }


        //Unsupported feature: Code Modification on "OnDelete".

        //trigger OnDelete()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        RemoveApplication(Type);
        ClearDataExchEntries;
        RemoveAppliedPaymentEntries;
        DeletePaymentMatchingDetails;
        FIND;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        RemoveApplication(Type);
        ClearPostExchEntries;
        #3..5
        */
        //end;


        //Unsupported feature: Code Modification on "OnRename".

        //trigger OnRename()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ERROR(Text000,TABLECAPTION);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //ERROR(Text000,TABLECAPTION);
        */
        //end;


        //Unsupported feature: Code Modification on "DisplayApplication(PROCEDURE 2)".

        //procedure DisplayApplication();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CASE "Statement Type" OF
          "Statement Type"::"Bank Reconciliation":
            CASE Type OF
        #4..27
            END;
          "Statement Type"::"Payment Application":
            BEGIN
              IF "Statement Amount" = 0 THEN
                ERROR(TransactionAmountMustNotBeZeroErr);
              PaymentApplication.SetBankAccReconcLine(Rec);
              PaymentApplication.RUNMODAL;
            END;
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..30
              TESTFIELD("Statement Amount");
        #33..36
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: PostExchField) (VariableCollection) on "ClearPostExchEntries(PROCEDURE 5)".


        //Unsupported feature: Property Modification (Name) on "ClearDataExchEntries(PROCEDURE 5)".



        //Unsupported feature: Code Modification on "ClearDataExchEntries(PROCEDURE 5)".

        //procedure ClearDataExchEntries();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DataExchField.DeleteRelatedRecords("Data Exch. Entry No.","Data Exch. Line No.");

        BankAccReconciliationLine.SETRANGE("Statement Type","Statement Type");
        BankAccReconciliationLine.SETRANGE("Bank Account No.","Bank Account No.");
        BankAccReconciliationLine.SETRANGE("Statement No.","Statement No.");
        BankAccReconciliationLine.SETRANGE("Data Exch. Entry No.","Data Exch. Entry No.");
        BankAccReconciliationLine.SETFILTER("Statement Line No.",'<>%1',"Statement Line No.");
        IF BankAccReconciliationLine.ISEMPTY THEN
          DataExchField.DeleteRelatedRecords("Data Exch. Entry No.",0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PostExchField.DeleteRelatedRecords("Posting Exch. Entry No.","Posting Exch. Line No.");
        #2..5
        BankAccReconciliationLine.SETRANGE("Posting Exch. Entry No.","Posting Exch. Entry No.");
        BankAccReconciliationLine.SETFILTER("Statement Line No.",'<>%1',"Statement Line No.");
        IF BankAccReconciliationLine.ISEMPTY THEN
          PostExchField.DeleteRelatedRecords("Posting Exch. Entry No.",0);
        */
        //end;

        //Unsupported feature: Property Deletion (Local) on "CreateDim(PROCEDURE 26)".


        //Unsupported feature: Property Deletion (Local) on "LookupShortcutDimCode(PROCEDURE 28)".



        //Unsupported feature: Code Modification on "RemoveAppliedPaymentEntries(PROCEDURE 9)".

        //procedure RemoveAppliedPaymentEntries();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        AppliedPmtEntry.SETRANGE("Statement Type","Statement Type");
        AppliedPmtEntry.SETRANGE("Bank Account No.","Bank Account No.");
        AppliedPmtEntry.SETRANGE("Statement No.","Statement No.");
        #4..7

        VALIDATE("Applied Amount",0);
        VALIDATE("Applied Entries",0);
        VALIDATE("Account No.",'');
        MODIFY(TRUE);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        MODIFY(TRUE);
        */
        //end;

        //Unsupported feature: Property Deletion (Local) on "GetCustomerLedgerEntriesInAmountRange(PROCEDURE 41)".


        //Unsupported feature: Property Deletion (Local) on "GetVendorLedgerEntriesInAmountRange(PROCEDURE 42)".
    }


    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    begin
        //TODO DimMgt.GetShortcutDimensions(Rec."Dimension Set ID", ShortcutDimCode);
    end;

    //Unsupported feature: Deletion (VariableCollection) on "ClearDataExchEntries(PROCEDURE 5).DataExchField(Variable 1000)".

}
