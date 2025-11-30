#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532070 tableextension70000040 extends "Bank Acc. Reconciliation" 
{
    fields
    {

        //Unsupported feature: Code Modification on ""Bank Account No."(Field 1).OnValidate".

        //trigger "(Field 1)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF "Statement No." = '' THEN BEGIN
              BankAcc.LOCKTABLE;
              BankAcc.GET("Bank Account No.");

              IF "Statement Type" = "Statement Type"::"Payment Application" THEN BEGIN
                SetLastPaymentStatementNo(BankAcc);
                "Statement No." := INCSTR(BankAcc."Last Payment Statement No.");
                BankAcc."Last Payment Statement No." := "Statement No.";
              END ELSE BEGIN
                SetLastStatementNo(BankAcc);
                "Statement No." := INCSTR(BankAcc."Last Statement No.");
                BankAcc."Last Statement No." := "Statement No.";
              END;
            #14..16
            END;

            CreateDim(DATABASE::"Bank Account",BankAcc."No.");
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            //Added Not allow new recon if already existis
            BankAccRecon.RESET;
            BankAccRecon.SETRANGE("Bank Account No.","Bank Account No.");
            IF BankAccRecon.FIND('-') THEN ERROR('An existing Reconcilliation already exists for Bank Account %1',"Bank Account No.");
            //Added Not allow new recon if already existis

            #1..4
              //Added
              BankAcc.TESTFIELD("Reconciliation Type");
              "Reconciliation Type":=BankAcc."Reconciliation Type";
              //Added

              IF "Statement Type" = "Statement Type"::"Payment Application" THEN BEGIN
                ValidateIfLastPaymentStatementHasNumber(BankAcc);

            #7..9
            #11..19
            */
        //end;
        field(50001;"Notes Line 1";Text[250])
        {
        }
        field(50002;"Notes Line 2";Text[250])
        {
        }
        field(50003;"Notes Line 3";Text[250])
        {
        }
        field(50004;"Notes Line 4";Text[250])
        {
        }
        field(50005;"Notes Line 5";Text[250])
        {
        }
        field(50006;"Notes Line 6";Text[250])
        {
        }
        field(50007;Status;Option)
        {
            OptionMembers = Open,"Pending Approval",Approved;
        }
        field(50008;"Reconciliation Based On";Option)
        {
            OptionMembers = " ","Cheque No","Document No";
        }
        field(39005981;"Reconciliation Type";Option)
        {
            Editable = true;
            OptionMembers = " ",Auto,Manual;
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TESTFIELD("Bank Account No.");
        TESTFIELD("Statement No.");
        BankAccRecon.RESET;
        #4..10
            IF PostedPaymentReconHdr.GET("Bank Account No.","Statement No.") THEN
              ERROR(Text000,"Statement No.");
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        // BankAccRecon.RESET;
        // BankAccRecon.SETRANGE(BankAccRecon."Bank Account No.","Bank Account No.");
        // IF BankAccRecon.FIND ('-') THEN
        // ERROR( Text003);


        #1..13
        */
    //end;

    //Unsupported feature: Property Deletion (Local) on "CreateDim(PROCEDURE 22)".


    //Unsupported feature: Property Deletion (Local) on "GetCurrencyCode(PROCEDURE 1)".



    //Unsupported feature: Code Modification on "MatchSingle(PROCEDURE 5)".

    //procedure MatchSingle();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        MatchBankRecLines.MatchSingle(Rec,DateRange);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        //MatchBankRecLines.MatchSingle(Rec,DateRange);
        MatchBankRecLines.MatchSingle2(Rec,DateRange);
        */
    //end;

    //Unsupported feature: Variable Insertion (Variable: PostingExch) (VariableCollection) on "ImportBankStatement(PROCEDURE 6)".



    //Unsupported feature: Code Modification on "ImportBankStatement(PROCEDURE 6)".

    //procedure ImportBankStatement();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF BankAccountCouldBeUsedForImport THEN BEGIN
          DataExch.INIT;
          ProcessBankAccRecLines.ImportBankStatement(Rec,DataExch);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IF BankAccountCouldBeUsedForImport THEN BEGIN
          PostingExch.INIT;
          ProcessBankAccRecLines.ImportBankStatement(Rec,PostingExch);
        END;
        */
    //end;

    //Unsupported feature: Property Deletion (Local) on "ValidateShortcutDimCode(PROCEDURE 7)".


    //Unsupported feature: Variable Insertion (Variable: PostingExch) (VariableCollection) on "ImportAndProcessToNewStatement(PROCEDURE 8)".


    //Unsupported feature: Variable Insertion (Variable: PostingExchDef) (VariableCollection) on "ImportAndProcessToNewStatement(PROCEDURE 8)".



    //Unsupported feature: Code Modification on "ImportAndProcessToNewStatement(PROCEDURE 8)".

    //procedure ImportAndProcessToNewStatement();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT SelectBankAccountToUse(BankAccount,TRUE) THEN
          EXIT;
        BankAccount.GetDataExchDef(DataExchDef);

        IF NOT DataExch.ImportFileContent(DataExchDef) THEN
          EXIT;

        CreateNewBankPaymentAppBatch(BankAccount."No.",BankAccReconciliation);
        ImportAndProcessStatement(BankAccReconciliation,DataExch);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IF NOT SelectBankAccountToUse(BankAccount,TRUE) THEN
          EXIT;
        BankAccount.GetDataExchDef(PostingExchDef);

        IF NOT PostingExch.ImportFileContent(PostingExchDef) THEN
        #6..8
        ImportAndProcessStatement(BankAccReconciliation,PostingExch);
        */
    //end;


    //Unsupported feature: Code Modification on "ImportAndProcessStatement(PROCEDURE 15)".

    //procedure ImportAndProcessStatement();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT ProcessBankAccRecLines.ImportBankStatement(BankAccReconciliation,DataExch) THEN
          EXIT;

        COMMIT;
        #5..7
          CODEUNIT.RUN(CODEUNIT::"Bank Acc. Reconciliation Post",BankAccReconciliation)
        ELSE
          OpenWorksheet(BankAccReconciliation);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IF NOT ProcessBankAccRecLines.ImportBankStatement(BankAccReconciliation,PostingExch) THEN
        #2..10
        */
    //end;

    //Unsupported feature: Property Modification (Name) on "SetLastPaymentStatementNo(PROCEDURE 9)".


    //Unsupported feature: Deletion (VariableCollection) on "ImportBankStatement(PROCEDURE 6).DataExch(Variable 1001)".


    //Unsupported feature: Deletion (VariableCollection) on "ImportAndProcessToNewStatement(PROCEDURE 8).DataExch(Variable 1002)".


    //Unsupported feature: Deletion (VariableCollection) on "ImportAndProcessToNewStatement(PROCEDURE 8).DataExchDef(Variable 1003)".


    //Unsupported feature: Property Modification (Name) on "ImportAndProcessStatement(PROCEDURE 15).DataExch(Parameter 1002)".


    var
        Text003: label 'There is an existing Reconciliation for this Bank. Compete before creating new.';
}
