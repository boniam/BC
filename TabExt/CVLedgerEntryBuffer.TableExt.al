#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532084 tableextension70000054 extends "CV Ledger Entry Buffer" 
{
    procedure CopyFromSavingsLedgEntry(CustLedgEntry: Record "Savings Ledger Entry")
    begin
        Rec.TransferFields(CustLedgEntry);
        Rec.Amount := CustLedgEntry.Amount;
        Rec."Amount (LCY)" := CustLedgEntry."Amount (LCY)";
        Rec."Remaining Amount" := CustLedgEntry."Remaining Amount";
        Rec."Remaining Amt. (LCY)" := CustLedgEntry."Remaining Amt. (LCY)";
        Rec."Original Amount" := CustLedgEntry."Original Amount";
        Rec."Original Amt. (LCY)" := CustLedgEntry."Original Amt. (LCY)";
    end;

    procedure CopyToSavingsLedgEntry(var CustLedgEntry: Record "Savings Ledger Entry")
    begin
        CustLedgEntry.TransferFields(Rec);
        CustLedgEntry.Amount := Rec.Amount;
        CustLedgEntry."Amount (LCY)" := Rec."Amount (LCY)";
        CustLedgEntry."Remaining Amount" := Rec."Remaining Amount";
        CustLedgEntry."Remaining Amt. (LCY)" := Rec."Remaining Amt. (LCY)";
        CustLedgEntry."Original Amount" := Rec."Original Amount";
        CustLedgEntry."Original Amt. (LCY)" := Rec."Original Amt. (LCY)";
    end;

    procedure CopyFromCreditLedgEntry(CustLedgEntry: Record "Credit Ledger Entry")
    begin
        Rec.TransferFields(CustLedgEntry);
        Rec.Amount := CustLedgEntry.Amount;
        Rec."Amount (LCY)" := CustLedgEntry."Amount (LCY)";
        Rec."Remaining Amount" := CustLedgEntry."Remaining Amount";
        Rec."Remaining Amt. (LCY)" := CustLedgEntry."Remaining Amt. (LCY)";
        Rec."Original Amount" := CustLedgEntry."Original Amount";
        Rec."Original Amt. (LCY)" := CustLedgEntry."Original Amt. (LCY)";
    end;

    procedure CopyToCreditLedgEntry(var CustLedgEntry: Record "Credit Ledger Entry")
    begin
        CustLedgEntry.TransferFields(Rec);
        CustLedgEntry.Amount := Rec.Amount;
        CustLedgEntry."Amount (LCY)" := Rec."Amount (LCY)";
        CustLedgEntry."Remaining Amount" := Rec."Remaining Amount";
        CustLedgEntry."Remaining Amt. (LCY)" := Rec."Remaining Amt. (LCY)";
        CustLedgEntry."Original Amount" := Rec."Original Amount";
        CustLedgEntry."Original Amt. (LCY)" := Rec."Original Amt. (LCY)";
    end;
}
