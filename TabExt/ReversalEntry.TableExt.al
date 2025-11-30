#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532062 tableextension70000032 extends "Reversal Entry"
{
    fields
    {
        modify("Entry Type")
        {
            OptionCaption = ' ,G/L Account,Customer,Vendor,Bank Account,Fixed Asset,Maintenance,VAT,Savings,Credit';

            //Unsupported feature: Property Modification (OptionString) on ""Entry Type"(Field 2)".

        }
        modify("Entry No.")
        {
            TableRelation = if ("Entry Type" = const("G/L Account")) "G/L Entry"
            else if ("Entry Type" = const(Customer)) "Cust. Ledger Entry"
            else if ("Entry Type" = const(Vendor)) "Vendor Ledger Entry"
            else if ("Entry Type" = const("Bank Account")) "Bank Account Ledger Entry"
            else if ("Entry Type" = const("Fixed Asset")) "FA Ledger Entry"
            else if ("Entry Type" = const(Maintenance)) "Maintenance Ledger Entry"
            else if ("Entry Type" = const(VAT)) "VAT Entry"
            else if ("Entry Type" = const(Savings)) "Savings Ledger Entry"
            else if ("Entry Type" = const(Credit)) "Credit Ledger Entry";
        }
        modify("Source Type")
        {
            OptionCaption = ' ,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';

            //Unsupported feature: Property Modification (OptionString) on ""Source Type"(Field 8)".

        }
        modify("Source No.")
        {
            TableRelation = if ("Source Type" = const(Customer)) Customer
            else if ("Source Type" = const(Vendor)) Vendor
            else if ("Source Type" = const("Bank Account")) "Bank Account"
            else if ("Source Type" = const("Fixed Asset")) "Fixed Asset";
            //TODO else if ("Source Type"=const(Savings)) "Savings Accounts"
            //TODO else if ("Source Type"=const(Credit)) "Credit Accounts";
        }
        modify("Bal. Account Type")
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';

            //Unsupported feature: Property Modification (OptionString) on ""Bal. Account Type"(Field 25)".

        }
        modify("Bal. Account No.")
        {
            TableRelation = if ("Bal. Account Type" = const("G/L Account")) "G/L Account"
            else if ("Bal. Account Type" = const(Customer)) Customer
            else if ("Bal. Account Type" = const(Vendor)) Vendor
            else if ("Bal. Account Type" = const("Bank Account")) "Bank Account"
            else if ("Bal. Account Type" = const("Fixed Asset")) "Fixed Asset"
            else if ("Bal. Account Type" = const(Savings)) "Savings Accounts"
            else if ("Bal. Account Type" = const(Credit)) "Credit Accounts";
        }
        // field(31;Status;Option)
        // {
        //     OptionMembers = Open,Pending,Approved,Rejected,Deffered;
        // }
        // field(32;"Approval Date";Date)
        // {
        // }
        field(33; "Reversal Appraised By"; Code[50])
        {
        }
    }


    //Unsupported feature: Code Modification on "InsertReversalEntry(PROCEDURE 7)".

    //procedure InsertReversalEntry();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GLSetup.GET;
    ReversalEntry.DELETEALL;
    PostApplied := FALSE;
    #4..12
    InsertFromMaintenanceLedgEntry(Number,RevType,NextLineNo);
    InsertFromVATEntry(TempRevertTransactionNo,Number,RevType,NextLineNo);
    InsertFromGLEntry(TempRevertTransactionNo,Number,RevType,NextLineNo);
    IF ReversalEntry.FIND('-') THEN;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..15
    InsertFromSavingsAccLedgEntry(Number,RevType,NextLineNo);
    InsertFromCreditAccLedgEntry(Number,RevType,NextLineNo);
    IF ReversalEntry.FIND('-') THEN;
    */
    //end;


    //Unsupported feature: Code Modification on "CheckEntries(PROCEDURE 14)".

    //procedure CheckEntries();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DtldCustLedgEntry.LOCKTABLE;
    DtldVendLedgEntry.LOCKTABLE;
    GLEntry.LOCKTABLE;
    CustLedgEntry.LOCKTABLE;
    VendLedgEntry.LOCKTABLE;
    BankAccLedgEntry.LOCKTABLE;
    FALedgEntry.LOCKTABLE;
    MaintenanceLedgEntry.LOCKTABLE;
    VATEntry.LOCKTABLE;
    GLReg.LOCKTABLE;
    #11..46
      REPEAT
        CheckMaintenance(MaintenanceLedgEntry);
      UNTIL MaintenanceLedgEntry.NEXT = 0;

    IF VATEntry.FIND('-') THEN
      REPEAT
        CheckVAT(VATEntry);
      UNTIL VATEntry.NEXT = 0;
    DateComprReg.CheckMaxDateCompressed(MaxPostingDate,1);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
    //Bett
    SavingsLedgEntry.LOCKTABLE;
    CreditLedgEntry.LOCKTABLE;
    //Bett
    #8..49
      //Bett
      IF SavingsLedgEntry.FIND('-') THEN
      REPEAT
        CheckSavAcc(SavingsLedgEntry);
      UNTIL SavingsLedgEntry.NEXT = 0;

      IF CreditLedgEntry.FIND('-') THEN
      REPEAT
        CheckCrAcc(CreditLedgEntry);
      UNTIL CreditLedgEntry.NEXT = 0;
      //Bett
    #51..55
    */
    //end;


    //Unsupported feature: Code Modification on "SetReverseFilter(PROCEDURE 1)".

    //procedure SetReverseFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF RevType = RevType::Transaction THEN BEGIN
      GLEntry.SETCURRENTKEY("Transaction No.");
      CustLedgEntry.SETCURRENTKEY("Transaction No.");
      VendLedgEntry.SETCURRENTKEY("Transaction No.");
      BankAccLedgEntry.SETCURRENTKEY("Transaction No.");
      FALedgEntry.SETCURRENTKEY("Transaction No.");
      MaintenanceLedgEntry.SETCURRENTKEY("Transaction No.");
      VATEntry.SETCURRENTKEY("Transaction No.");
      GLEntry.SETRANGE("Transaction No.",Number);
      CustLedgEntry.SETRANGE("Transaction No.",Number);
      VendLedgEntry.SETRANGE("Transaction No.",Number);
      BankAccLedgEntry.SETRANGE("Transaction No.",Number);
      FALedgEntry.SETRANGE("Transaction No.",Number);
      MaintenanceLedgEntry.SETRANGE("Transaction No.",Number);
      VATEntry.SETRANGE("Transaction No.",Number);
    #16..18
      CustLedgEntry.SETRANGE("Entry No.",GLReg."From Entry No.",GLReg."To Entry No.");
      VendLedgEntry.SETRANGE("Entry No.",GLReg."From Entry No.",GLReg."To Entry No.");
      BankAccLedgEntry.SETRANGE("Entry No.",GLReg."From Entry No.",GLReg."To Entry No.");
      FALedgEntry.SETCURRENTKEY("G/L Entry No.");
      FALedgEntry.SETRANGE("G/L Entry No.",GLReg."From Entry No.",GLReg."To Entry No.");
      MaintenanceLedgEntry.SETCURRENTKEY("G/L Entry No.");
      MaintenanceLedgEntry.SETRANGE("G/L Entry No.",GLReg."From Entry No.",GLReg."To Entry No.");
      VATEntry.SETRANGE("Entry No.",GLReg."From VAT Entry No.",GLReg."To VAT Entry No.");
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
      //Bett
      SavingsLedgEntry.SETCURRENTKEY("Transaction No.");
      CreditLedgEntry.SETCURRENTKEY("Transaction No.");
      //Bett
    #6..12
      //Bett
      SavingsLedgEntry.SETRANGE("Transaction No.",Number);
      CreditLedgEntry.SETRANGE("Transaction No.",Number);
      //Bett
    #13..21
      //Bett\
      CreditLedgEntry.SETRANGE("Entry No.",GLReg."From Entry No.",GLReg."To Entry No.");
      SavingsLedgEntry.SETRANGE("Entry No.",GLReg."From Entry No.",GLReg."To Entry No.");
      //Bett
    #22..27
    */
    //end;

    //Unsupported feature: Parameter Insertion (Parameter: SavLedEntry2) (ParameterCollection) on "CopyReverseFilters(PROCEDURE 15)".


    //Unsupported feature: Parameter Insertion (Parameter: CredLedEntry2) (ParameterCollection) on "CopyReverseFilters(PROCEDURE 15)".



    //Unsupported feature: Code Modification on "CopyReverseFilters(PROCEDURE 15)".

    //procedure CopyReverseFilters();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GLEntry2.COPY(GLEntry);
    CustLedgEntry2.COPY(CustLedgEntry);
    VendLedgEntry2.COPY(VendLedgEntry);
    BankAccLedgEntry2.COPY(BankAccLedgEntry);
    VATEntry2.COPY(VATEntry);
    FALedgEntry2.COPY(FALedgEntry);
    MaintenanceLedgEntry2.COPY(MaintenanceLedgEntry);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
    //Bett
    SavLedEntry2.COPY(SavingsLedgEntry);
    CredLedEntry2.COPY(CreditLedgEntry);
    //Bett
    MaintenanceLedgEntry2.COPY(MaintenanceLedgEntry);
    */
    //end;

    //Unsupported feature: Property Modification (Name) on "ShowBankAccLedgEntries(PROCEDURE 6)".



    //Unsupported feature: Code Modification on "ShowBankAccLedgEntries(PROCEDURE 6)".

    //procedure ShowBankAccLedgEntries();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    PAGE.RUN(0,BankAccLedgEntry);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    PAGE.RUN(0,CreditLedgEntry);
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: SavingAcc) (VariableCollection) on "Caption(PROCEDURE 3)".


    //Unsupported feature: Variable Insertion (Variable: CreditAcc) (VariableCollection) on "Caption(PROCEDURE 3)".



    //Unsupported feature: Code Modification on "Caption(PROCEDURE 3)".

    //procedure Caption();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF "Entry Type" = "Entry Type"::"G/L Account" THEN BEGIN
      IF GLEntry.GET("Entry No.") THEN;
      IF GLAcc.GET(GLEntry."G/L Account No.") THEN;
    #4..17
      IF BankAcc.GET(BankAccLedgEntry."Bank Account No.") THEN;
      EXIT(STRSUBSTNO('%1 %2 %3',BankAcc.TABLECAPTION,BankAcc."No.",BankAcc.Name));
    END;
    IF "Entry Type" = "Entry Type"::"Fixed Asset" THEN BEGIN
      IF FALedgEntry.GET("Entry No.") THEN;
      IF FA.GET(FALedgEntry."FA No.") THEN;
    #24..29
    END;
    IF "Entry Type" = "Entry Type"::VAT THEN
      EXIT(STRSUBSTNO('%1',VATEntry.TABLECAPTION));
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..20

    //Bett
    IF "Entry Type" = "Entry Type"::Savings THEN BEGIN
      IF SavingsLedgEntry.GET("Entry No.") THEN;
      IF SavingAcc.GET(SavingsLedgEntry."Customer No.") THEN;
      EXIT(STRSUBSTNO('%1 %2 %3',SavingAcc.TABLECAPTION,SavingAcc."No.",SavingAcc.Name));
    END;

    IF "Entry Type" = "Entry Type"::Credit THEN BEGIN
      IF CreditLedgEntry.GET("Entry No.") THEN;
      IF CreditAcc.GET(CreditLedgEntry."Customer No.") THEN;
      EXIT(STRSUBSTNO('%1 %2 %3',CreditAcc.TABLECAPTION,CreditAcc."No.",CreditAcc.Name));
    END;
    //Bett
    #21..32
    */
    //end;


    //Unsupported feature: Code Modification on "InsertFromGLEntry(PROCEDURE 40)".

    //procedure InsertFromGLEntry();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TempRevertTransactionNo.FINDSET;
    REPEAT
      IF RevType = RevType::Transaction THEN
        GLEntry.SETRANGE("Transaction No.",TempRevertTransactionNo.Number);
      IF GLEntry.FINDSET THEN
        REPEAT
          CLEAR(ReversalEntry);
          IF RevType = RevType::Register THEN
            ReversalEntry."G/L Register No." := Number;
    #10..33
          ReversalEntry.INSERT;
        UNTIL GLEntry.NEXT = 0;
    UNTIL TempRevertTransactionNo.NEXT = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
         // MESSAGE('GL Entry No. %1',GLEntry."Entry No.");
    #7..36
    */
    //end;

    procedure ShowBankAccLedgEntries()
    begin
        //TODO  Page.Run(0,BankAccLedgEntry);
    end;

    local procedure InsertFromSavingsAccLedgEntry(Number: Integer; RevType: Option Transaction,Register; var NextLineNo: Integer)
    var
        BankAcc: Record "Savings Accounts";
    begin
        if SavingsLedgEntry.FindSet then
            repeat
                // MESSAGE('Me too ooh % 1',SavingsLedgEntry."Entry No.");
                Clear(ReversalEntry);
                if RevType = Revtype::Register then
                    ReversalEntry."G/L Register No." := Number;
                ReversalEntry."Reversal Type" := RevType;
                ReversalEntry."Entry Type" := ReversalEntry."entry type"::Savings;
                ReversalEntry."Entry No." := SavingsLedgEntry."Entry No.";
                BankAcc.Get(SavingsLedgEntry."Customer No.");
                ReversalEntry."Account No." := BankAcc."No.";
                ReversalEntry."Account Name" := BankAcc.Name;
                ReversalEntry."Posting Date" := SavingsLedgEntry."Posting Date";
                ReversalEntry."Source Code" := SavingsLedgEntry."Source Code";
                ReversalEntry."Journal Batch Name" := SavingsLedgEntry."Journal Batch Name";
                ReversalEntry."Transaction No." := SavingsLedgEntry."Transaction No.";
                ReversalEntry."Currency Code" := SavingsLedgEntry."Currency Code.";
                ReversalEntry.Description := SavingsLedgEntry.Description;
                ReversalEntry.Amount := SavingsLedgEntry.Amount;
                ReversalEntry."Debit Amount" := SavingsLedgEntry."Debit Amount";
                ReversalEntry."Credit Amount" := SavingsLedgEntry."Credit Amount";
                ReversalEntry."Amount (LCY)" := SavingsLedgEntry."Amount (LCY)";
                ReversalEntry."Debit Amount (LCY)" := SavingsLedgEntry."Debit Amount (LCY)";
                ReversalEntry."Credit Amount (LCY)" := SavingsLedgEntry."Credit Amount (LCY)";
                ReversalEntry."Document Type" := SavingsLedgEntry."Document Type";
                ReversalEntry."Document No." := SavingsLedgEntry."Document No.";
                ReversalEntry."Bal. Account Type" := SavingsLedgEntry."Bal. Account Type";
                ReversalEntry."Bal. Account No." := SavingsLedgEntry."Bal. Account No.";
                ReversalEntry."Line No." := NextLineNo;
                NextLineNo := NextLineNo + 1;
                ReversalEntry.Insert;
            until SavingsLedgEntry.Next = 0;
    end;

    local procedure InsertFromCreditAccLedgEntry(Number: Integer; RevType: Option Transaction,Register; var NextLineNo: Integer)
    var
        BankAcc: Record "Credit Accounts";
    begin
        if CreditLedgEntry.FindSet then
            repeat
                //MESSAGE('Me too ooh % 1',SavingsLedgEntry."Entry No.");
                Clear(ReversalEntry);
                if RevType = Revtype::Register then
                    ReversalEntry."G/L Register No." := Number;
                ReversalEntry."Reversal Type" := RevType;
                ReversalEntry."Entry Type" := ReversalEntry."entry type"::Credit;
                ReversalEntry."Entry No." := CreditLedgEntry."Entry No.";
                BankAcc.Get(CreditLedgEntry."Customer No.");
                ReversalEntry."Account No." := BankAcc."No.";
                ReversalEntry."Account Name" := BankAcc.Name;
                ReversalEntry."Posting Date" := CreditLedgEntry."Posting Date";
                ReversalEntry."Source Code" := CreditLedgEntry."Source Code";
                ReversalEntry."Journal Batch Name" := CreditLedgEntry."Journal Batch Name";
                ReversalEntry."Transaction No." := CreditLedgEntry."Transaction No.";
                ReversalEntry."Currency Code" := CreditLedgEntry."Currency Code";
                ReversalEntry.Description := CreditLedgEntry.Description;
                ReversalEntry.Amount := CreditLedgEntry.Amount;
                ReversalEntry."Debit Amount" := CreditLedgEntry."Debit Amount";
                ReversalEntry."Credit Amount" := CreditLedgEntry."Credit Amount";
                ReversalEntry."Amount (LCY)" := CreditLedgEntry."Amount (LCY)";
                ReversalEntry."Debit Amount (LCY)" := CreditLedgEntry."Debit Amount (LCY)";
                ReversalEntry."Credit Amount (LCY)" := CreditLedgEntry."Credit Amount (LCY)";
                ReversalEntry."Document Type" := CreditLedgEntry."Document Type";
                ReversalEntry."Document No." := CreditLedgEntry."Document No.";
                ReversalEntry."Bal. Account Type" := CreditLedgEntry."Bal. Account Type";
                ReversalEntry."Bal. Account No." := CreditLedgEntry."Bal. Account No.";
                ReversalEntry."Line No." := NextLineNo;
                NextLineNo := NextLineNo + 1;
                ReversalEntry.Insert;
            until CreditLedgEntry.Next = 0;
    end;

    local procedure CheckSavAcc(SavLedger: Record "Savings Ledger Entry")
    var
        SavAcc: Record "Savings Accounts";
    begin
        SavAcc.Get(SavLedger."Customer No.");
        Rec.CheckFAPostingDate(
          SavLedger."Posting Date", SavLedger.TableCaption,
          SavLedger."Entry No.");
        SavAcc.CheckBlockedCustOnJnls(SavAcc, SavLedger."Document Type", false);
        if SavLedger.Reversed then
            Rec.AlreadyReversedEntry(SavLedger.TableCaption, SavLedger."Entry No.");
    end;

    local procedure CheckCrAcc(CreditLedger: Record "Credit Ledger Entry")
    var
        CreditAcc: Record "Credit Accounts";
    begin
        CreditAcc.Get(CreditLedger."Customer No.");
        Rec.CheckPostingDate(
          CreditLedger."Posting Date", CreditLedger.TableCaption,
          BankAccLedgEntry."Entry No.");
        CreditAcc.CheckBlockedCustOnJnls(CreditAcc, CreditLedger."Document Type", false);
        if CreditLedger.Reversed then
            Rec.AlreadyReversedEntry(CreditLedger.TableCaption, CreditLedger."Entry No.");
    end;

    procedure ShowSavingAccLedgEntries()
    begin
        Page.Run(0, SavingsLedgEntry);
    end;

    var
        SavingsLedgEntry: Record "Savings Ledger Entry";
        BankAccLedgEntry: Record "Bank Account Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
        CreditLedgEntry: Record "Credit Ledger Entry";
}
