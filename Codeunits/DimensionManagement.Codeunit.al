#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532090 DimensionManagement408
{

    trigger OnRun()
    begin

        //  OBJECT Modification DimensionManagement(Codeunit 408)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=06122017D;
        //      Time=152528T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target=DimensionManagement(Codeunit 408);
        //    }
        //    CHANGES
        //    {
        //      { PropertyModification;
        //                           Target=TypeToTableID1(PROCEDURE 11).Type(Parameter 1000);
        //                           Property=OptionString;
        //                           OriginalValue="G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner";
        //                           ModifiedValue="G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CASE Type OF
        //                                            Type::"G/L Account":
        //                                              EXIT(DATABASE::"G/L Account");
        //                                          #4..10
        //                                              EXIT(DATABASE::"Fixed Asset");
        //                                            Type::"IC Partner":
        //                                              EXIT(DATABASE::"IC Partner");
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..13
        //                                            Type::Savings:
        //                                              EXIT(DATABASE::"Savings Accounts");
        //                                            Type::Credit:
        //                                              EXIT(DATABASE::"Credit Accounts");
        //                                          END;
        //                                        END;
        //  
        //                           Target=TypeToTableID1(PROCEDURE 11) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::"Salesperson/Purchaser");
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::"G/L Account");
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::Customer);
        //                                          #4..22
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::"Service Item");
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::"Cash Flow Manual Expense");
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::"Cash Flow Manual Revenue");
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..25
        //                                          //Extension
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::"Savings Accounts");
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::"Credit Accounts");
        //                                          InsertObject(TempAllObjWithCaption,DATABASE::Loans);
        //                                        END;
        //  
        //                           Target=SetupObjectNoList(PROCEDURE 40) }
        //      { Insertion         ;InsertAfter=GetConsolidatedDimFilterByDimFilter(PROCEDURE 37);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE "***CoreTEC***"@42();
        //                             BEGIN
        //                             END;
        //  
        //                             PROCEDURE ValidateShortcutDimValues2@43(FieldNumber@1000 : Integer;VAR ShortcutDimCode@1001 : Code[20];VAR DimSetID@1004 : Integer) : Integer;
        //                             VAR
        //                               DimVal@1002 : Record "Dimension Value";
        //                               TempDimSetEntry@1005 : TEMPORARY Record "Dimension Set Entry";
        //                             BEGIN
        //                               ValidateDimValueCode(FieldNumber,ShortcutDimCode);
        //                               DimVal."Dimension Code" := GLSetupShortcutDimCode[FieldNumber];
        //                               IF ShortcutDimCode <> '' THEN
        //                                 DimVal.GET(DimVal."Dimension Code",ShortcutDimCode);
        //                               GetDimensionSet(TempDimSetEntry,DimSetID);
        //                               IF TempDimSetEntry.GET(TempDimSetEntry."Dimension Set ID",DimVal."Dimension Code") THEN
        //                                 IF TempDimSetEntry."Dimension Value Code" <> ShortcutDimCode THEN
        //                                   TempDimSetEntry.DELETE;
        //                               IF ShortcutDimCode <> '' THEN BEGIN
        //                                 TempDimSetEntry."Dimension Code" := DimVal."Dimension Code";
        //                                 TempDimSetEntry."Dimension Value Code" := DimVal.Code;
        //                                 TempDimSetEntry."Dimension Value ID" := DimVal."Dimension Value ID";
        //                                 IF TempDimSetEntry.INSERT THEN;
        //                               END;
        //                               DimSetID := GetDimensionSetID(TempDimSetEntry);
        //                               EXIT(DimSetID);
        //                             END;
        //  
        //                             PROCEDURE GetDimensionNo@38(VAR DimCode@1000 : Code[20]) : Integer;
        //                             VAR
        //                               GeneralLedgerSetup@1001 : Record "General Ledger Setup";
        //                             BEGIN
        //                               GeneralLedgerSetup.GET;
        //                               IF DimCode = GeneralLedgerSetup."Global Dimension 1 Code" THEN
        //                                 EXIT(1)
        //                               ELSE IF DimCode = GeneralLedgerSetup."Global Dimension 2 Code" THEN
        //                                 EXIT(2)
        //                               ELSE IF DimCode = GeneralLedgerSetup."Shortcut Dimension 3 Code" THEN
        //                                 EXIT(3)
        //                               ELSE IF DimCode = GeneralLedgerSetup."Shortcut Dimension 4 Code" THEN
        //                                 EXIT(4)
        //                               ELSE IF DimCode = GeneralLedgerSetup."Shortcut Dimension 5 Code" THEN
        //                                 EXIT(5)
        //                               ELSE IF DimCode = GeneralLedgerSetup."Shortcut Dimension 6 Code" THEN
        //                                 EXIT(6)
        //                               ELSE IF DimCode = GeneralLedgerSetup."Shortcut Dimension 7 Code" THEN
        //                                 EXIT(7)
        //                               ELSE IF DimCode = GeneralLedgerSetup."Shortcut Dimension 8 Code" THEN
        //                                 EXIT(8)
        //                             END;
        //  
        //                             PROCEDURE CheckJnlLineDimComb@1102755000(VAR JnlLineDim@1000 : Record "Journal Line Dimension") : Boolean;
        //                             BEGIN
        //                               IF NOT TestDimValue(JnlLineDim) THEN
        //                                 EXIT(FALSE);
        //                               IF CheckNewDimValue THEN
        //                                 IF NOT TestNewDimValue(JnlLineDim) THEN
        //                                   EXIT(FALSE);
        //                               EXIT(TRUE);
        //                             END;
        //  
        //                             PROCEDURE TestDimValue@95(VAR JnlLineDim@1000 : Record "Journal Line Dimension") : Boolean;
        //                             VAR
        //                               i@1001 : Integer;
        //                             BEGIN
        //                               TempDimBuf1.RESET;
        //                               TempDimBuf1.DELETEALL;
        //                               IF JnlLineDim.FINDSET THEN BEGIN
        //                                 i := 1;
        //                                 REPEAT
        //                                   TempDimBuf1.INIT;
        //                                   TempDimBuf1."Table ID" := DATABASE::"Journal Line Dimension";
        //                                   TempDimBuf1."Dimension Code" := JnlLineDim."Dimension Code";
        //                                   IF JnlLineDim."Dimension Value Code" <> '' THEN BEGIN
        //                                     TempDimBuf1."Entry No." := i;
        //                                     TempDimBuf1."Dimension Value Code" := JnlLineDim."Dimension Value Code";
        //                                     TempDimBuf1.INSERT;
        //                                     i := i + 1;
        //                                   END;
        //                                   IF JnlLineDim."New Dimension Value Code" <> '' THEN
        //                                     CheckNewDimValue := TRUE;
        //                                 UNTIL JnlLineDim.NEXT = 0;
        //                               END;
        //                               EXIT(CheckDimComb);
        //                             END;
        //  
        //                             PROCEDURE TestNewDimValue@101(VAR JnlLineDim@1000 : Record "Journal Line Dimension") : Boolean;
        //                             VAR
        //                               i@1001 : Integer;
        //                             BEGIN
        //                               TempDimBuf1.RESET;
        //                               TempDimBuf1.DELETEALL;
        //                               IF JnlLineDim.FINDSET THEN BEGIN
        //                                 i := 1;
        //                                 REPEAT
        //                                   TempDimBuf1.INIT;
        //                                   TempDimBuf1."Table ID" := DATABASE::"Journal Line Dimension";
        //                                   TempDimBuf1."Dimension Code" := JnlLineDim."Dimension Code";
        //                                   IF JnlLineDim."New Dimension Value Code" <> '' THEN BEGIN
        //                                     TempDimBuf1."Entry No." := i;
        //                                     TempDimBuf1."Dimension Value Code" := JnlLineDim."New Dimension Value Code";
        //                                     TempDimBuf1.INSERT;
        //                                     i := i + 1;
        //                                   END;
        //                                 UNTIL JnlLineDim.NEXT = 0;
        //                               END;
        //                               EXIT(CheckDimComb);
        //                             END;
        //  
        //                             PROCEDURE CheckJnlLineDimValuePosting@44(VAR JnlLineDim@1000 : Record "Journal Line Dimension";TableID@1001 : ARRAY [10] OF Integer;No@1002 : ARRAY [10] OF Code[20]) : Boolean;
        //                             VAR
        //                               i@1005 : Integer;
        //                             BEGIN
        //                               TempDimBuf2.RESET;
        //                               TempDimBuf2.DELETEALL;
        //                               IF JnlLineDim.FINDSET THEN BEGIN
        //                                 i := 1;
        //                                 REPEAT
        //                                   IF (NOT CheckDimValue(JnlLineDim."Dimension Code",JnlLineDim."Dimension Value Code")) OR
        //                                     (NOT CheckDim(JnlLineDim."Dimension Code"))
        //                                   THEN BEGIN
        //                                     DimValuePostingErr := DimErr;
        //                                     EXIT(FALSE);
        //                                   END;
        //                                   TempDimBuf2.INIT;
        //                                   TempDimBuf2."Table ID" := DATABASE::"Journal Line Dimension";
        //                                   TempDimBuf2."Dimension Code" := JnlLineDim."Dimension Code";
        //                                   IF JnlLineDim."Dimension Value Code" <> '' THEN BEGIN
        //                                     TempDimBuf2."Entry No." := i;
        //                                     TempDimBuf2."Dimension Value Code" := JnlLineDim."Dimension Value Code";
        //                                     TempDimBuf2.INSERT;
        //                                     i := i + 1;
        //                                   END;
        //                                   IF JnlLineDim."New Dimension Value Code" <> '' THEN BEGIN
        //                                     TempDimBuf2."Entry No." := i;
        //                                     TempDimBuf2."Dimension Value Code" := JnlLineDim."Dimension Value Code";
        //                                     TempDimBuf2.INSERT;
        //                                     i := i + 1;
        //                                   END;
        //                                 UNTIL JnlLineDim.NEXT = 0;
        //                               END;
        //                               EXIT(CheckValuePosting(TableID,No));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=LastDimSetIDInFilter(Variable 1037);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CheckNewDimValue@1038 : Boolean;
        //                           }
        //                            }
        //    }
        //    CODE
        //    {
        //  
        //      BEGIN
        //      END.
        //    }
        //  }
        //  
        //  

    end;
}
