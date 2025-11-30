#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532048 tableextension70000018 extends "Gen. Journal Line"
{
    fields
    {
        modify("Account No.")
        {
            TableRelation = if ("Account Type" = const("G/L Account")) "G/L Account" where("Account Type" = const(Posting),
                                                                                          Blocked = const(false))
            else if ("Account Type" = const(Customer)) Customer
            else if ("Account Type" = const(Vendor)) Vendor
            else if ("Account Type" = const("Bank Account")) "Bank Account"
            else if ("Account Type" = const("Fixed Asset")) "Fixed Asset"
            else if ("Account Type" = const("IC Partner")) "IC Partner"
            else if ("Account Type" = const(Savings)) "Savings Accounts"
            else if ("Account Type" = const(Credit)) "Credit Accounts";
            trigger OnAfterValidate()

            begin
                //error on deceased members
                //also check blocked on custjnls

                case "Account Type" of
                    "Account Type"::Savings:
                        begin
                            ValidateSavings();
                        end;
                    "Account Type"::Credit:
                        begin
                            ValidateCreditAcc();
                        end;

                end;

            end;
        }

        //Unsupported feature: Property Modification (Data type) on "Description(Field 8)".

        modify("Bal. Account No.")
        {
            TableRelation = if ("Bal. Account Type" = const("G/L Account")) "G/L Account" where("Account Type" = const(Posting),
                                                                                               Blocked = const(false))
            else if ("Bal. Account Type" = const(Customer)) Customer
            else if ("Bal. Account Type" = const(Vendor)) Vendor
            else if ("Bal. Account Type" = const("Bank Account")) "Bank Account"
            else if ("Bal. Account Type" = const("Fixed Asset")) "Fixed Asset"
            else if ("Bal. Account Type" = const("IC Partner")) "IC Partner"
            else if ("Bal. Account Type" = const(Savings)) "Savings Accounts"
            else if ("Bal. Account Type" = const(Credit)) "Credit Accounts";
        }
        modify("Bal. Account Type")
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';

            //Unsupported feature: Property Modification (OptionString) on ""Bal. Account Type"(Field 63)".

        }

        //Unsupported feature: Code Modification on ""Account Type"(Field 3).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF ("Account Type" IN ["Account Type"::Customer,"Account Type"::Vendor,"Account Type"::"Fixed Asset",
                               "Account Type"::"IC Partner"]) AND
           ("Bal. Account Type" IN ["Bal. Account Type"::Customer,"Bal. Account Type"::Vendor,"Bal. Account Type"::"Fixed Asset",
        #4..43
        IF "Account Type" <> "Account Type"::Customer THEN
          VALIDATE("Credit Card No.",'');

        VALIDATE("Deferral Code",'');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..46
        IF "Deferral Code" <> '' THEN
          IF "Account Type" IN ["Account Type"::"Fixed Asset","Account Type"::"IC Partner"] THEN
            ERROR(AccTypeNotSupportedErr);
        */
        //end;


        //Unsupported feature: Code Modification on ""Account No."(Field 4).OnValidate".

        //trigger "(Field 4)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF "Account No." <> xRec."Account No." THEN BEGIN
          ClearAppliedAutomatically;
          VALIDATE("Job No.",'');
        #4..77
              VALIDATE("Payment Terms Code");
              CheckPaymentTolerance;
            END;
          "Account Type"::Vendor:
            BEGIN
              Vend.GET("Account No.");
        #84..95
              "Posting Group" := Vend."Vendor Posting Group";
              "Salespers./Purch. Code" := Vend."Purchaser Code";
              "Payment Terms Code" := Vend."Payment Terms Code";
              VALIDATE("Bill-to/Pay-to No.","Account No.");
              VALIDATE("Sell-to/Buy-from No.","Account No.");
              IF NOT SetCurrencyCode("Bal. Account Type","Bal. Account No.") THEN
        #102..105
              THEN
                IF NOT CONFIRM(Text014,FALSE,Vend.TABLECAPTION,Vend."No.",Vend.FIELDCAPTION("Pay-to Vendor No."),
                     Vend."Pay-to Vendor No.")
                THEN
                  ERROR('');
              VALIDATE("Payment Terms Code");
        #112..181

        VALIDATE("IC Partner G/L Acc. No.",GetDefaultICPartnerGLAccNo);
        ValidateApplyRequirements(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..80
          //Post new ledgers

          "Account Type"::Savings:
            BEGIN
              SavAcc.GET("Account No.");
              SavAcc.CheckBlockedCustOnJnls(SavAcc,"Document Type",FALSE);
              {IF SavAcc."IC Partner Code" <> '' THEN BEGIN
                IF GenJnlTemplate.GET("Journal Template Name") THEN;
                IF (SavAcc."IC Partner Code" <> '' ) AND ICPartner.GET(SavAcc."IC Partner Code") THEN BEGIN
                  ICPartner.CheckICPartnerIndirect(FORMAT("Account Type"),"Account No.");
                  "IC Partner Code" := SavAcc."IC Partner Code";
                END;

              END;
              }
              UpdateDescription(SavAcc.Name);
              //"Payment Method Code" := Cust."Payment Method Code";
              //VALIDATE("Recipient Bank Account",SavAcc."Preferred Bank Account");
              "Posting Group" := SavAcc."Customer Posting Group";
              "Salespers./Purch. Code" := SavAcc."Recruited By";

               "Member No.":=SavAcc."Member No.";
               "Group Code":=SavAcc."Group Account No";
              //"Payment Terms Code" := SavAcc."Payment Terms Code";
        #99..101
                "Currency Code" := SavAcc."Currency Code";
              ClearPostingGroups;
              {IF (SavAcc."Bill-to Customer No." <> '') AND (SavAcc."Bill-to Customer No." <> "Account No.") THEN
                IF NOT CONFIRM(Text014,FALSE,SavAcc.TABLECAPTION,Cust."No.",SavAcc.FIELDCAPTION("Bill-to Customer No."),
                     SavAcc."Bill-to Customer No.")
        #109..111
              }
              CheckPaymentTolerance;
            END;

        //Credit Acc
        "Account Type"::Credit:
            BEGIN
              CrAcc.GET("Account No.");
              CrAcc.CheckBlockedCustOnJnls(CrAcc,"Document Type",FALSE);
              {IF SavAcc."IC Partner Code" <> '' THEN BEGIN
                IF GenJnlTemplate.GET("Journal Template Name") THEN;
                IF (SavAcc."IC Partner Code" <> '' ) AND ICPartner.GET(SavAcc."IC Partner Code") THEN BEGIN
                  ICPartner.CheckICPartnerIndirect(FORMAT("Account Type"),"Account No.");
                  "IC Partner Code" := SavAcc."IC Partner Code";
                END;

              END;
              }
              UpdateDescription(CrAcc.Name);
              //"Payment Method Code" := Cust."Payment Method Code";
              //VALIDATE("Recipient Bank Account",SavAcc."Preferred Bank Account");
              "Posting Group" := CrAcc."Customer Posting Group";
              "Salespers./Purch. Code" := CrAcc."Recruited By";
              "Member No.":=CrAcc."Member No.";
              "Group Code":=CrAcc."Group Account No";
              //"Payment Terms Code" := SavAcc."Payment Terms Code";
              VALIDATE("Bill-to/Pay-to No.","Account No.");
              VALIDATE("Sell-to/Buy-from No.","Account No.");
              IF NOT SetCurrencyCode("Bal. Account Type","Bal. Account No.") THEN
                "Currency Code" := CrAcc."Currency Code";
              ClearPostingGroups;
              {IF (SavAcc."Bill-to Customer No." <> '') AND (SavAcc."Bill-to Customer No." <> "Account No.") THEN
                IF NOT CONFIRM(Text014,FALSE,SavAcc.TABLECAPTION,Cust."No.",SavAcc.FIELDCAPTION("Bill-to Customer No."),
                     SavAcc."Bill-to Customer No.")
                THEN
                  ERROR('');
              VALIDATE("Payment Terms Code");
              }
              CheckPaymentTolerance;
            END;
        #81..184
        */
        //end;


        //Unsupported feature: Code Modification on ""Bal. Account No."(Field 11).OnValidate".

        //trigger  Account No()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        VALIDATE("Job No.",'');

        IF xRec."Bal. Account Type" IN ["Bal. Account Type"::Customer,"Bal. Account Type"::Vendor,
        #4..92
              VALIDATE("Payment Terms Code");
              CheckPaymentTolerance;
            END;
          "Bal. Account Type"::Vendor:
            BEGIN
              Vend.GET("Bal. Account No.");
        #99..112
              "Posting Group" := Vend."Vendor Posting Group";
              "Salespers./Purch. Code" := Vend."Purchaser Code";
              "Payment Terms Code" := Vend."Payment Terms Code";
              VALIDATE("Bill-to/Pay-to No.","Bal. Account No.");
              VALIDATE("Sell-to/Buy-from No.","Bal. Account No.");
              IF ("Account No." = '') OR ("Account Type" = "Account Type"::"G/L Account") THEN
        #119..124
                     Vend."Pay-to Vendor No.")
                THEN
                  ERROR('');
              VALIDATE("Payment Terms Code");
              CheckPaymentTolerance;
            END;
        #131..202

        VALIDATE("IC Partner G/L Acc. No.",GetDefaultICPartnerGLAccNo);
        ValidateApplyRequirements(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..95
          //Savings Accounts
          "Bal. Account Type"::Savings:
            BEGIN
              SavAcc.GET("Bal. Account No.");
              SavAcc.CheckBlockedCustOnJnls(SavAcc,"Document Type",FALSE);
              {IF savacc."IC Partner Code" <> '' THEN BEGIN
                IF GenJnlTemplate.GET("Journal Template Name") THEN;
                IF (savacc."IC Partner Code" <> '') AND ICPartner.GET(Cust."IC Partner Code") THEN BEGIN
                  ICPartner.CheckICPartnerIndirect(FORMAT("Bal. Account Type"),"Bal. Account No.");
                  "IC Partner Code" := savacc."IC Partner Code";
                END;
              END;
              }
              IF "Account No." = '' THEN
                Description := SavAcc.Name;

              //"Payment Method Code" := savacc."Payment Method Code";
              //VALIDATE("Recipient Bank Account",savacc."Preferred Bank Account");
              "Posting Group" := SavAcc."Customer Posting Group";
              "Salespers./Purch. Code" := SavAcc."Recruited By";
             // "Payment Terms Code" := savacc."Payment Terms Code";
        #116..118
                "Currency Code" := SavAcc."Currency Code";
              IF ("Account Type" = "Account Type"::"Bank Account") AND ("Currency Code" = '') THEN
                "Currency Code" := SavAcc."Currency Code";
              ClearBalancePostingGroups;
              //IF (savacc."Bill-to Customer No." <> '') AND (savacc."Bill-to Customer No." <> "Bal. Account No.") THEN
                //IF NOT CONFIRM(Text014,FALSE,savacc.TABLECAPTION,savacc."No.",savacc.FIELDCAPTION("Bill-to Customer No."),
                    // savacc."Bill-to Customer No.")
               // THEN
                //  ERROR('');
        #128..130

           "Bal. Account Type"::Credit:
            BEGIN
            CrAcc.GET("Bal. Account No.");
              CrAcc.CheckBlockedCustOnJnls(CrAcc,"Document Type",FALSE);
              {IF savacc."IC Partner Code" <> '' THEN BEGIN
                IF GenJnlTemplate.GET("Journal Template Name") THEN;
                IF (crAcc."IC Partner Code" <> '') AND ICPartner.GET(Cust."IC Partner Code") THEN BEGIN
                  ICPartner.CheckICPartnerIndirect(FORMAT("Bal. Account Type"),"Bal. Account No.");
                  "IC Partner Code" := crAcc."IC Partner Code";
                END;
              END;
              }
              IF "Account No." = '' THEN
                Description := CrAcc.Name;

              //"Payment Method Code" := savacc."Payment Method Code";
              //VALIDATE("Recipient Bank Account",savacc."Preferred Bank Account");
              "Posting Group" := CrAcc."Customer Posting Group";
              "Salespers./Purch. Code" := CrAcc."Recruited By";
             // "Payment Terms Code" := crAcc."Payment Terms Code";
              VALIDATE("Bill-to/Pay-to No.","Bal. Account No.");
              VALIDATE("Sell-to/Buy-from No.","Bal. Account No.");
              IF ("Account No." = '') OR ("Account Type" = "Account Type"::"G/L Account") THEN
                "Currency Code":= CrAcc."Currency Code";
              IF ("Account Type" = "Account Type"::"Bank Account") AND ("Currency Code" = '') THEN
                "Currency Code" := CrAcc."Currency Code";
              ClearBalancePostingGroups;
              //IF (savacc."Bill-to Customer No." <> '') AND (savacc."Bill-to Customer No." <> "Bal. Account No.") THEN
                //IF NOT CONFIRM(Text014,FALSE,savacc.TABLECAPTION,savacc."No.",savacc.FIELDCAPTION("Bill-to Customer No."),
                    // savacc."Bill-to Customer No.")
               // THEN
                //  ERROR('');
              VALIDATE("Payment Terms Code");
              CheckPaymentTolerance;
            END;
        #96..205
        */
        //end;


        //Unsupported feature: Code Modification on "Amount(Field 13).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetCurrency;
        IF "Currency Code" = '' THEN
          "Amount (LCY)" := Amount
        ELSE
          "Amount (LCY)" := ROUND(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Posting Date","Currency Code",
                Amount,"Currency Factor"));

        Amount := ROUND(Amount,Currency."Amount Rounding Precision");
        IF (CurrFieldNo <> 0) AND
           (CurrFieldNo <> FIELDNO("Applies-to Doc. No.")) AND
        #13..34
          CreateTempJobJnlLine;
          UpdatePricesFromJobJnlLine;
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
        FillDebitCreditLCY;//**Coretec
        #10..37
        */
        //end;


        //Unsupported feature: Code Modification on ""Bal. Account Type"(Field 63).OnValidate".

        //trigger  Account Type"(Field 63)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF ("Account Type" IN ["Account Type"::Customer,"Account Type"::Vendor,"Account Type"::"Fixed Asset",
                               "Account Type"::"IC Partner"]) AND
           ("Bal. Account Type" IN ["Bal. Account Type"::Customer,"Bal. Account Type"::Vendor,"Bal. Account Type"::"Fixed Asset",
                                    "Bal. Account Type"::"IC Partner"])
        THEN
          ERROR(
            Text000,
            FIELDCAPTION("Account Type"),FIELDCAPTION("Bal. Account Type"));
        VALIDATE("Bal. Account No.",'');
        VALIDATE("IC Partner G/L Acc. No.",'');
        IF "Bal. Account Type" IN
           ["Bal. Account Type"::Customer,"Bal. Account Type"::Vendor,"Bal. Account Type"::"Bank Account"]
        THEN BEGIN
          VALIDATE("Bal. Gen. Posting Type","Bal. Gen. Posting Type"::" ");
          VALIDATE("Bal. Gen. Bus. Posting Group",'');
        #16..47
        END;
        IF "Bal. Account Type" <> "Bal. Account Type"::"Bank Account" THEN
          VALIDATE("Credit Card No.",'');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        IF ("Account Type" IN ["Account Type"::Customer,"Account Type"::Vendor,"Account Type"::Savings,"Account Type"::Credit,"Account Type"::"Fixed Asset",
                               "Account Type"::"IC Partner"]) AND
           ("Bal. Account Type" IN ["Bal. Account Type"::Customer,"Bal. Account Type"::Savings,"Bal. Account Type"::Credit,"Bal. Account Type"::Vendor,"Bal. Account Type"::"Fixed Asset",
        #4..11
           ["Bal. Account Type"::Customer,"Bal. Account Type"::Vendor,"Bal. Account Type"::"Bank Account","Bal. Account Type"::Credit,"Bal. Account Type"::Savings]
        #13..50
        */
        //end;

        //Unsupported feature: Deletion on ""Recipient Bank Account"(Field 288).OnValidate".



        //Unsupported feature: Code Modification on ""Deferral Code"(Field 1700).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF "Deferral Code" <> '' THEN
          TESTFIELD("Account Type","Account Type"::"G/L Account");

        DeferralUtilities.DeferralCodeOnValidate("Deferral Code",DeferralDocType::"G/L","Journal Template Name","Journal Batch Name",
          0,'',"Line No.",GetDeferralAmount,"Posting Date",Description,"Currency Code");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        IF "Deferral Code" <> '' THEN
          IF "Account Type" IN ["Account Type"::"Fixed Asset","Account Type"::"IC Partner"] THEN
            ERROR(AccTypeNotSupportedErr);
        #3..5
        */
        //end;
        field(50000; "Transaction Type"; Option)
        {
            OptionCaption = ' ,Loan,Repayment,Interest Due,Interest Paid,Bills,Appraisal';
            OptionMembers = " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal;

            trigger OnValidate()
            begin
                /*IF "Transaction Type"="Transaction Type"::"Registration Fee" THEN
                  Description:='Registration Fee';
                IF "Transaction Type"="Transaction Type"::Loan THEN
                  Description:='Loan';
                IF "Transaction Type"="Transaction Type"::Repayment THEN
                  Description:='Loan Repayment';
                IF "Transaction Type"="Transaction Type"::Withdrawal THEN
                  Description:='Withdrawal';
                IF "Transaction Type"="Transaction Type"::"Interest Due" THEN
                  Description:='Interest Due';
                IF "Transaction Type"="Transaction Type"::"Interest Paid" THEN
                  Description:='Interest Paid';
                IF "Transaction Type"="Transaction Type"::"Benevolent Fund" THEN
                  Description:='ABF Fund';
                IF "Transaction Type"="Transaction Type"::"Deposit Contribution" THEN
                  Description:='Shares Contribution';
                IF "Transaction Type"="Transaction Type"::"Appraisal Fee" THEN
                  Description:='Appraisal Fee';
                IF "Transaction Type"="Transaction Type"::"Application` Fee" THEN
                  Description:='Application Fee';
                IF "Transaction Type"="Transaction Type"::"Unallocated Funds" THEN
                  Description:='Unallocated Funds';
                         */


                //GenSet.GET;
                /*
                IF "Account Type"="Account Type"::Member THEN BEGIN
                CustMember.RESET;
                CustMember.SETRANGE(CustMember."No.","Account No.");
                IF CustMember.FIND('-') THEN BEGIN
                IF "Transaction Type"="Transaction Type"::Bills THEN
                "Bal. Account No.":=GenSet."Bill Account"
                ELSE
                "Bal. Account No.":='';
                END;
                END;
                
                
                
                PartOfAcc:='';
                
                PartOfAcc:=COPYSTR("Account No.",1,3);
                
                IF ((PartOfAcc='S01') OR (PartOfAcc='S02') OR (PartOfAcc='S06') OR (PartOfAcc='S09')  ) AND ("Transaction Type"<>"Transaction Type"::"Deposit Contribution") THEN
                ERROR('The chosen transaction type should be deposit contribution');
                
                IF ((PartOfAcc='S03') OR (PartOfAcc='S04')) AND ("Transaction Type"<>"Transaction Type"::"Share Capital") THEN
                ERROR('The chosen transaction type should be share Capital');
                
                IF ((PartOfAcc='L01') OR (PartOfAcc='L04') OR (PartOfAcc='L05')) AND ("Transaction Type"<>"Transaction Type"::" ") THEN
                ERROR('The transaction type should be blank');
                */

            end;
        }
        field(50001; "Loan No"; Code[20])
        {
            TableRelation = Loans."Loan No." where("Loan Account" = field("Account No."),
                                                    Posted = const(true));

            trigger OnValidate()
            begin
                //PKK
                /*
                IF Loans.GET("Loan No") THEN BEGIN
                  Loans.CALCFIELDS(Loans."Outstanding Balance");
                  IF Loans."Outstanding Balance"+Amount=0 THEN BEGIN
                     Loans."Last Advice Date":=TODAY;
                     Loans."Advice Type":=Loans."Advice Type"::Stoppage;
                     Loans.MODIFY;
                   END;
                
                  IF Loans."Outstanding Balance"+Amount<0 THEN
                    ERROR('Cannot post an overpaid loan');
                END;
                 */

            end;
        }
        field(50002; "Loan Product Type"; Code[20])
        {
        }
        field(50003; "Group Code"; Code[20])
        {
        }
        field(50004; "Member No."; Code[20])
        {
        }
        field(50005; "Loan Span"; Option)
        {
            OptionCaption = ' ,Short Term,Long Term';
            OptionMembers = " ","Short Term","Long Term";
        }
        field(39005600; "Grant No"; Code[20])
        {
        }
        field(39005601; "Purch. Order No."; Code[20])
        {
        }
        field(39005602; "Close Year Entry"; Boolean)
        {
            Editable = false;
        }
        field(39005603; "Debit Amount (LCY)"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Debit Amount';

            trigger OnValidate()
            begin
                Rec.GetCurrency;
                Rec."Debit Amount" := ROUND(Rec."Debit Amount", Currency."Amount Rounding Precision");
                Rec.Correction := Rec."Debit Amount" < 0;
                Rec.Amount := Rec."Debit Amount";
                Rec.Validate(Rec.Amount);
            end;
        }
        field(39005604; "Credit Amount (LCY)"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Credit Amount';

            trigger OnValidate()
            begin
                Rec.GetCurrency;
                Rec."Credit Amount" := ROUND(Rec."Credit Amount", Currency."Amount Rounding Precision");
                Rec.Correction := Rec."Credit Amount" < 0;
                Rec.Amount := -Rec."Credit Amount";
                Rec.Validate(Rec.Amount);
            end;
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GenJnlAlloc.LOCKTABLE;
    LOCKTABLE;
    GenJnlTemplate.GET("Journal Template Name");
    #4..6

    ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
    ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9

    //CoreTEC
    UserSetup.RESET;
    IF UserSetup.GET(USERID) THEN BEGIN
      "Shortcut Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
      "Shortcut Dimension 2 Code" := UserSetup."Global Dimension 2 Code";
    END ELSE
     ERROR(Text020,USERID);
    */
    //end;


    //Unsupported feature: Code Modification on "SetUpNewLine(PROCEDURE 9)".

    //procedure SetUpNewLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GenJnlTemplate.GET("Journal Template Name");
    GenJnlBatch.GET("Journal Template Name","Journal Batch Name");
    GenJnlLine.SETRANGE("Journal Template Name","Journal Template Name");
    #4..9
         (Balance - LastGenJnlLine."Balance (LCY)" = 0) AND
         NOT LastGenJnlLine.EmptyLine
      THEN
        IncrementDocumentNo;
    END ELSE BEGIN
      "Posting Date" := WORKDATE;
      "Document Date" := WORKDATE;
    #17..32
      "Account Type" := "Account Type"::"G/L Account";
    VALIDATE("Bal. Account No.",GenJnlBatch."Bal. Account No.");
    Description := '';
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..12
        "Document No." := INCSTR("Document No.");
    #14..35
    */
    //end;


    //Unsupported feature: Code Modification on "RenumberDocumentNo(PROCEDURE 68)".

    //procedure RenumberDocumentNo();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TESTFIELD("Check Printed",FALSE);

    GenJnlBatch.GET("Journal Template Name","Journal Batch Name");
    IF GenJnlBatch."No. Series" = '' THEN
      EXIT;
    #6..27
    RenumberDocNoOnLines(DocNo,GenJnlLine2);

    GET("Journal Template Name","Journal Batch Name","Line No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #3..30
    */
    //end;


    //Unsupported feature: Code Modification on "RenumberDocNoOnLines(PROCEDURE 69)".

    //procedure RenumberDocNoOnLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    FirstDocNo := DocNo;
    WITH GenJnlLine2 DO BEGIN
      SETCURRENTKEY("Journal Template Name","Journal Batch Name","Document No.");
    #4..8
        REPEAT
          IF "Document No." = FirstDocNo THEN
            EXIT;
          IF NOT First AND (("Document No." <> PrevDocNo) OR ("Bal. Account No." <> '')) AND NOT LastGenJnlLine.EmptyLine THEN
            DocNo := INCSTR(DocNo);
          PrevDocNo := "Document No.";
          IF "Document No." <> '' THEN BEGIN
            IF "Applies-to ID" = "Document No." THEN
              RenumberAppliesToID(GenJnlLine2,"Document No.",DocNo);
            RenumberAppliesToDocNo(GenJnlLine2,"Document No.",DocNo);
          END;
          GenJnlLine3.GET("Journal Template Name","Journal Batch Name","Line No.");
          GenJnlLine3."Document No." := DocNo;
          GenJnlLine3.MODIFY;
          First := FALSE;
          LastGenJnlLine := GenJnlLine2
        UNTIL NEXT = 0
      END
    END
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..11
          IF NOT First AND ("Document No." <> PrevDocNo) AND NOT LastGenJnlLine.EmptyLine THEN
            DocNo := INCSTR(DocNo);
          PrevDocNo := "Document No.";
          IF ("Applies-to ID" <> '') AND ("Applies-to ID" = "Document No.") THEN
            RenumberAppliesToID(GenJnlLine2,"Document No.",DocNo);
          RenumberAppliesToDocNo(GenJnlLine2,"Document No.",DocNo);
    #20..27
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: Savings) (VariableCollection) on "IsAdHocDescription(PROCEDURE 44)".


    //Unsupported feature: Variable Insertion (Variable: Credit) (VariableCollection) on "IsAdHocDescription(PROCEDURE 44)".



    //Unsupported feature: Code Modification on "IsAdHocDescription(PROCEDURE 44)".

    //procedure IsAdHocDescription();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF Description = '' THEN
      EXIT(FALSE);
    IF xRec."Account No." = '' THEN
    #4..7
        EXIT(GLAccount.GET(xRec."Account No.") AND (GLAccount.Name <> Description));
      xRec."Account Type"::Customer:
        EXIT(Customer.GET(xRec."Account No.") AND (Customer.Name <> Description));
      xRec."Account Type"::Vendor:
        EXIT(Vendor.GET(xRec."Account No.") AND (Vendor.Name <> Description));
      xRec."Account Type"::"Bank Account":
    #14..17
        EXIT(ICPartner.GET(xRec."Account No.") AND (ICPartner.Name <> Description));
    END;
    EXIT(FALSE);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
      xRec."Account Type"::Savings:
        EXIT(Savings.GET(xRec."Account No.") AND (Savings.Name <> Description));
      xRec."Account Type"::Credit:
        EXIT(CrAcc.GET(xRec."Account No.") AND (CrAcc.Name <> Description));
    #11..20
    */
    //end;


    //Unsupported feature: Code Modification on "ExportPaymentFile(PROCEDURE 81)".

    //procedure ExportPaymentFile();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF NOT FINDSET THEN
      ERROR(NothingToExportErr);
    SETRANGE("Journal Template Name","Journal Template Name");
    SETRANGE("Journal Batch Name","Journal Batch Name");
    TESTFIELD("Check Printed",FALSE);

    GenJnlBatch.GET("Journal Template Name","Journal Batch Name");
    GenJnlBatch.TESTFIELD("Bal. Account Type",GenJnlBatch."Bal. Account Type"::"Bank Account");
    #9..16
      CODEUNIT.RUN(BankAcc.GetPaymentExportCodeunitID,Rec)
    ELSE
      CODEUNIT.RUN(CODEUNIT::"Exp. Launcher Gen. Jnl.",Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    #6..19
    */
    //end;

    //Unsupported feature: Property Modification (Name) on "IncrementDocumentNo(PROCEDURE 94)".



    //Unsupported feature: Code Modification on "IncrementDocumentNo(PROCEDURE 94)".

    //procedure IncrementDocumentNo();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF GenJnlBatch."No. Series" <> '' THEN BEGIN
      NoSeriesMgt.SetNoSeriesLineFilter(NoSeriesLine,GenJnlBatch."No. Series","Posting Date");
      IF NoSeriesLine."Increment-by No." > 1 THEN
        NoSeriesMgt.IncrementNoText("Document No.",NoSeriesLine."Increment-by No.")
      ELSE
        "Document No." := INCSTR("Document No.");
    END ELSE
      "Document No." := INCSTR("Document No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    IF "Amount (LCY)" > 0 THEN
      BEGIN
        "Debit Amount (LCY)" := "Amount (LCY)";
        "Credit Amount (LCY)" := 0;
      END
    ELSE IF "Amount (LCY)" < 0 THEN
      BEGIN
        "Credit Amount (LCY)" := "Amount (LCY)";
        "Debit Amount (LCY)" := 0;
      END
    ELSE IF "Amount (LCY)" = 0 THEN
      BEGIN
        "Credit Amount (LCY)" := 0;
        "Debit Amount (LCY)" := 0;
      END
    */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "IncrementDocumentNo(PROCEDURE 94).NoSeriesLine(Variable 1001)".


    var
        Text020: label 'User %1 does not exist in the user setup';

    var
        AccTypeNotSupportedErr: label 'You cannot specify a deferral code for this type of account.';
        SavAcc: Record "Savings Accounts";
        CrAcc: Record "Credit Accounts";
        Loans: Record Loans;
        UserSetup: Record "User Setup";

    local procedure ValidateSavings()
    var
        Cust: Record "Savings Accounts";
        Members: Record Members;
    begin
        Cust.Reset();
        Cust.SetRange("No.", "Account No.");
        if Cust.FindFirst() THEN begin


            "Member No." := Cust."Member No.";
            Members.GET("Member No.");


            /*IF Members.Status = Members.Status::Deceased THEN
                Error('Cannot post on a deceased account');*/
            //ERROR('Member %1 is not Active',"Member No.");


            Cust.CheckBlockedCustOnJnls(Cust, "Document Type", FALSE);

            "Posting Group" := Cust."Customer Posting Group";
            if "Currency Code" = '' then
                "Currency Code" := Cust."Currency Code";
        end else begin
            "Member No." := '';

        end;
    end;

    local procedure ValidateCreditAcc()
    var
        Cust: Record "Credit Accounts";
        Members: Record Members;
    begin
        Cust.Reset();
        Cust.SetRange("No.", "Account No.");
        if Cust.FindFirst() then begin

            "Member No." := Cust."Member No.";
            Members.GET("Member No.");


            /*IF Members.Status = Members.Status::Deceased THEN
                Error('Cannot post on a deceased account');*/
            //ERROR('Member %1 is not Active',"Member No.");


            // Cust.CheckBlockedCustOnJnls(Cust, "Document Type", FALSE);

            "Posting Group" := Cust."Customer Posting Group";

            if "Currency Code" = '' then
                "Currency Code" := Cust."Currency Code";
        end else begin
            "Member No." := '';

        end;

    end;
}
