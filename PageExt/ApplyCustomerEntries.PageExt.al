#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532180 pageextension70000063 extends "Apply Customer Entries"
{
    layout
    {

        //Unsupported feature: Property Modification (Name) on "ApplyingCustomerNo(Control 71)".


        //Unsupported feature: Property Modification (Name) on "ApplyingDescription(Control 85)".

    }

    //Unsupported feature: Property Modification (OptionString) on "CalcType(Variable 1029)".

    //var
    //>>>> ORIGINAL VALUE:
    //CalcType : Direct,GenJnlLine,SalesHeader,ServHeader;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //CalcType : Direct,GenJnlLine,SalesHeader,ServHeader,Receipt;
    //Variable type has not been exported.

    var
        ReceiptLine: Record "Receipt Line";
        ReceiptHeader: Record "Receipts Header";
        GenJnlLineApply: Boolean;


    //Unsupported feature: Code Modification on "SetApplyingCustLedgEntry(PROCEDURE 9)".

    //procedure SetApplyingCustLedgEntry();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CASE CalcType OF
      CalcType::SalesHeader:
        BEGIN
    #4..65
          ApplyingCustLedgEntry."Posting Date" := GenJnlLine."Posting Date";
          ApplyingCustLedgEntry."Document Type" := GenJnlLine."Document Type";
          ApplyingCustLedgEntry."Document No." := GenJnlLine."Document No.";
          IF GenJnlLine."Bal. Account Type" = GenJnlLine."Account Type"::Customer THEN BEGIN
            ApplyingCustLedgEntry."Customer No." := GenJnlLine."Bal. Account No.";
            Customer.GET(ApplyingCustLedgEntry."Customer No.");
            ApplyingCustLedgEntry.Description := Customer.Name;
          END ELSE BEGIN
            ApplyingCustLedgEntry."Customer No." := GenJnlLine."Account No.";
            ApplyingCustLedgEntry.Description := GenJnlLine.Description;
          END;
          ApplyingCustLedgEntry."Currency Code" := GenJnlLine."Currency Code";
          ApplyingCustLedgEntry.Amount := GenJnlLine.Amount;
          ApplyingCustLedgEntry."Remaining Amount" := GenJnlLine.Amount;
          CalcApplnAmount;
        END;
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..68
          ApplyingCustLedgEntry."Customer No." := GenJnlLine."Account No.";
          ApplyingCustLedgEntry.Description := GenJnlLine.Description;
    #77..81

      //Receipts
      CalcType::Receipt:
        BEGIN
          ApplyingCustLedgEntry."Entry No." := 1;
          ApplyingCustLedgEntry."Posting Date" := ReceiptLine.Date;
          ApplyingCustLedgEntry."Document Type" := ApplyingCustLedgEntry."Document Type"::Invoice;
          ApplyingCustLedgEntry."Document No." := ReceiptLine.No;
          ApplyingCustLedgEntry."Customer No." := ReceiptLine."Account No.";
          ApplyingCustLedgEntry.Description := ReceiptLine."Account Name";
          ApplyingCustLedgEntry."Currency Code" := ReceiptLine."Currency Code";
          ApplyingCustLedgEntry.Amount := -ReceiptLine.Amount;
          ApplyingCustLedgEntry."Remaining Amount" := -ReceiptLine.Amount;
          CalcApplnAmount;
        END;
    END;
    */
    //end;


    //Unsupported feature: Code Modification on "GetAppliesToID(PROCEDURE 16)".

    //procedure GetAppliesToID();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CASE CalcType OF
      CalcType::GenJnlLine:
        AppliesToID := GenJnlLine."Applies-to ID";
      CalcType::SalesHeader:
        AppliesToID := SalesHeader."Applies-to ID";
      CalcType::ServHeader:
        AppliesToID := ServHeader."Applies-to ID";
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
      CalcType::Receipt://Receipt
        AppliesToID := ReceiptLine."Applies-to ID";
    END;
    */
    //end;


    //Unsupported feature: Code Modification on "CalcApplnAmount(PROCEDURE 4)".

    //procedure CalcApplnAmount();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    AppliedAmount := 0;
    PmtDiscAmount := 0;
    DifferentCurrenciesInAppln := FALSE;
    #4..123
              END;
          END;
        END;
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..126

     //Receipts
      CalcType::Receipt:
        BEGIN
          FindAmountRounding;

          CASE ApplnType OF
            ApplnType::"Applies-to Doc. No.":
              BEGIN
                AppliedCustLedgEntry := Rec;
                WITH AppliedCustLedgEntry DO BEGIN
                  CALCFIELDS("Remaining Amount");

                  IF "Currency Code" <> ApplnCurrencyCode THEN
                    "Remaining Amount" :=
                      CurrExchRate.ExchangeAmtFCYToFCY(
                        ApplnDate,"Currency Code",ApplnCurrencyCode,"Remaining Amount");

                  AppliedAmount := ROUND("Remaining Amount",AmountRoundingPrecision);

                  IF NOT DifferentCurrenciesInAppln THEN
                    DifferentCurrenciesInAppln := ApplnCurrencyCode <> "Currency Code";

                END;
                CheckRounding;
              END;

            ApplnType::"Applies-to ID":
              BEGIN
                AppliedCustLedgEntry.SETCURRENTKEY("Customer No.",Open,Positive);
                AppliedCustLedgEntry.SETRANGE("Customer No.",ReceiptLine."Account No.");

                AppliedCustLedgEntry.SETRANGE(Open,TRUE);
                AppliedCustLedgEntry.SETRANGE("Applies-to ID",ReceiptLine."Applies-to ID");

                HandlChosenEntries(2,
                  GenJnlLine.Amount,
                  GenJnlLine."Currency Code",
                  GenJnlLine."Posting Date");

              END;
          END;
        END;
     //Receipts
    END;
    */
    //end;


    //Unsupported feature: Code Modification on "HandlChosenEntries(PROCEDURE 14)".

    //procedure HandlChosenEntries();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF AppliedCustLedgEntry.FINDSET(FALSE,FALSE) THEN BEGIN
      REPEAT
        AppliedCustLedgEntryTemp := AppliedCustLedgEntry;
    #4..47
                CurrentAmount := CurrentAmount +
                  AppliedCustLedgEntryTemp."Remaining Amount" - AppliedCustLedgEntryTemp."Remaining Pmt. Disc. Possible";
              END ELSE BEGIN
                IF (CurrentAmount + AppliedCustLedgEntryTemp."Remaining Amount" >= 0) <> (CurrentAmount >= 0) THEN BEGIN
                  PmtDiscAmount := PmtDiscAmount + PossiblePmtDisc;
                  AppliedAmount := AppliedAmount + CorrectionAmount;
                END;
                CurrentAmount := CurrentAmount + AppliedCustLedgEntryTemp."Remaining Amount" -
                  AppliedCustLedgEntryTemp."Remaining Pmt. Disc. Possible";
                PossiblePmtDisc := AppliedCustLedgEntryTemp."Remaining Pmt. Disc. Possible";
              END;
        END ELSE BEGIN
          IF ((CurrentAmount - PossiblePmtDisc + AppliedCustLedgEntryTemp."Amount to Apply") * CurrentAmount) <= 0 THEN BEGIN
    #61..88
      AppliedCustLedgEntryTemp.SETRANGE(Positive);

    UNTIL NOT AppliedCustLedgEntryTemp.FINDFIRST;
    PmtDiscAmount += PossiblePmtDisc;
    CheckRounding;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..50
                PossiblePmtDisc := AppliedCustLedgEntryTemp."Remaining Pmt. Disc. Possible";
    #51..56
    #58..91
    CheckRounding;
    */
    //end;

    procedure SetReceipts(NewReceiptLine: Record "Receipt Line"; var NewCustLedgEntry: Record "Cust. Ledger Entry"; ApplnTypeSelect: Integer)
    var
        TotalAdjCostLCY: Decimal;
    begin
        ReceiptLine := NewReceiptLine;
        Rec.CopyFilters(NewCustLedgEntry);
        ApplyingAmount := -ReceiptLine.Amount;

        ReceiptHeader.Reset;
        ReceiptHeader.SetRange(ReceiptHeader."No.", NewReceiptLine.No);
        if ReceiptHeader.Find('-') then begin
            ApplnDate := ReceiptHeader.Date;
            ApplnCurrencyCode := ReceiptHeader."Currency Code";
            CalcType := Calctype::Receipt;
        end;
        case ApplnTypeSelect of
            ReceiptLine.FieldNo("Applies-to Doc. No."):
                ApplnType := Applntype::"Applies-to Doc. No.";
            ReceiptLine.FieldNo("Applies-to ID"):
                ApplnType := Applntype::"Applies-to ID";
        end;

        SetApplyingCustLedgEntry;
    end;

    //Unsupported feature: Deletion (VariableCollection) on "SetApplyingCustLedgEntry(PROCEDURE 9).Customer(Variable 1001)".

}
