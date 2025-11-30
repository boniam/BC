#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532579 "Budget Workplan"
{
    ApplicationArea = All;
    DataCaptionExpression = BudgetName;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SaveValues = true;
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(BudgetName; BudgetName)
                {
                    ApplicationArea = All;
                    Caption = 'Workplan Code';
                    TableRelation = Workplan;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        GLBudgetNames: Page "Workplan List";
                    begin
                        /*
                        GLBudgetNames.LOOKUPMODE := TRUE;
                        GLBudgetNames.SETRECORD(GLBudgetName);
                        IF GLBudgetNames.RUNMODAL = ACTION::LookupOK THEN BEGIN
                          GLBudgetNames.GETRECORD(GLBudgetName);
                          BudgetName := GLBudgetName."Workplan Code";
                          Text := GLBudgetName."Workplan Code";
                          ValidateBudgetName;
                          ValidateLineDimCode;
                          ValidateColumnDimCode;
                          UpdateMatrixSubform;
                          EXIT(TRUE);
                        END;
                        
                        ValidateBudgetName;
                        ValidateLineDimCode;
                        ValidateColumnDimCode;
                        CurrPage.UPDATE;
                        EXIT(FALSE);
                        */


                        GLBudgetNames.LookupMode := true;
                        GLBudgetNames.SetRecord(GLBudgetName);
                        if GLBudgetNames.RunModal = Action::LookupOK then begin
                            GLBudgetNames.GetRecord(GLBudgetName);
                            BudgetName := GLBudgetName."Workplan Code";
                            Text := GLBudgetName."Workplan Code";
                            ValidateBudgetName;
                            ValidateLineDimCode;
                            ValidateColumnDimCode;
                            CurrPage.Update;
                            UpdateMatrixSubform;
                            exit(true);
                        end else begin
                            ValidateBudgetName;
                            ValidateLineDimCode;
                            ValidateColumnDimCode;
                            CurrPage.Update;
                            exit(false);
                        end;

                    end;

                    trigger OnValidate()
                    begin
                        ValidateBudgetName;
                        ValidateLineDimCode;
                        ValidateColumnDimCode;

                        UpdateMatrixSubform;
                    end;
                }
                field(LineDimCode; LineDimCode)
                {
                    ApplicationArea = All;
                    Caption = 'Show as Lines';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        NewCode: Text[30];
                    begin
                        NewCode := GetDimSelection(LineDimCode);
                        if NewCode = LineDimCode then
                            exit(false);

                        Text := NewCode;
                        LineDimCode := NewCode;
                        ValidateLineDimCode;
                        LineDimCodeOnAfterValidate;
                        exit(true);
                    end;

                    trigger OnValidate()
                    var
                        MATRIX_SetWanted: Option First,Previous,Same,Next;
                    begin
                        if (UpperCase(LineDimCode) = UpperCase(ColumnDimCode)) and (LineDimCode <> '') then begin
                            ColumnDimCode := '';
                            ValidateColumnDimCode;
                        end;
                        ValidateLineDimCode;
                        MATRIX_GenerateColumnCaptions(Matrix_setwanted::First);
                        LineDimCodeOnAfterValidate;
                    end;
                }
                field(ColumnDimCode; ColumnDimCode)
                {
                    ApplicationArea = All;
                    Caption = 'Show as Columns';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        NewCode: Text[30];
                        MATRIX_Step: Option First,Previous,Same,Next;
                    begin
                        NewCode := GetDimSelection(ColumnDimCode);
                        if NewCode = ColumnDimCode then
                            exit(false);

                        Text := NewCode;
                        ColumnDimCode := NewCode;
                        ValidateColumnDimCode;
                        MATRIX_GenerateColumnCaptions(Matrix_step::First);
                        ColumnDimCodeOnAfterValidate;
                        exit(true);
                    end;

                    trigger OnValidate()
                    var
                        MATRIX_Step: Option First,Previous,Same,Next;
                    begin
                        if (UpperCase(LineDimCode) = UpperCase(ColumnDimCode)) and (LineDimCode <> '') then begin
                            LineDimCode := '';
                            ValidateLineDimCode;
                        end;
                        ValidateColumnDimCode;
                        MATRIX_GenerateColumnCaptions(Matrix_step::First);
                        ColumnDimCodeOnAfterValidate;
                    end;
                }
                field(PeriodType; PeriodType)
                {
                    ApplicationArea = All;
                    Caption = 'View by';
                    Enabled = PeriodTypeEnable;
                    OptionCaption = 'Day,Week,Month,Quarter,Year,Accounting Period';

                    //TODO trigger OnValidate()
                    // begin
                    //     REC.FindPeriod('');
                    //     PeriodTypeOnAfterValidate;
                    // end;
                }
                field(RoundingFactor; RoundingFactor)
                {
                    ApplicationArea = All;
                    Caption = 'Rounding Factor';
                    OptionCaption = 'None,1,1000,1000000';

                    trigger OnValidate()
                    begin
                        UpdateMatrixSubform;
                    end;
                }
                field(ShowColumnName; ShowColumnName)
                {
                    ApplicationArea = All;
                    Caption = 'Show Column Name';

                    trigger OnValidate()
                    begin
                        ShowColumnNameOnPush;
                    end;
                }
            }
            part(MatrixForm; "Budget Workplan Matrix")
            {
            }
            group(Filters)
            {
                Caption = 'Filters';
                field(DateFilter; DateFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Date Filter';

                    trigger OnValidate()
                    var
                    //TODO  ApplicationManagement: Codeunit ApplicationManagement;
                    begin
                        //TODO if ApplicationManagement.MakeDateFilter(DateFilter) = 0 then;
                        GLAccBudgetBuf.SetFilter("Date Filter", DateFilter);
                        DateFilter := GLAccBudgetBuf.GetFilter("Date Filter");
                        InternalDateFilter := DateFilter;
                        DateFilterOnAfterValidate;
                    end;
                }
                field(GLAccFilter; GLAccFilter)
                {
                    ApplicationArea = All;
                    Caption = 'G/L Account Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        GLAccList: Page "Workplan Activities";
                    begin
                        GLAccList.LookupMode(true);
                        if not (GLAccList.RunModal = Action::LookupOK) then
                            exit(false);

                        Text := GLAccList.GetSelectionFilter;
                        exit(true);
                    end;

                    trigger OnValidate()
                    begin
                        GLAccFilterOnAfterValidate;
                    end;
                }
                field(GlobalDim1Filter; GlobalDim1Filter)
                {
                    ApplicationArea = All;
                    CaptionClass = '1,3,1';
                    Caption = 'Global Dimension 1 Filter';
                    Enabled = GlobalDim1FilterEnable;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(LookUpDimFilter(GLSetup."Global Dimension 1 Code", Text));
                    end;

                    trigger OnValidate()
                    begin
                        GlobalDim1FilterOnAfterValidat;
                    end;
                }
                field(GlobalDim2Filter; GlobalDim2Filter)
                {
                    ApplicationArea = All;
                    CaptionClass = '1,3,2';
                    Caption = 'Global Dimension 2 Filter';
                    Enabled = GlobalDim2FilterEnable;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(LookUpDimFilter(GLSetup."Global Dimension 2 Code", Text));
                    end;

                    trigger OnValidate()
                    begin
                        GlobalDim2FilterOnAfterValidat;
                    end;
                }
                field(BudgetDim1Filter; BudgetDim1Filter)
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClass(1);
                    Caption = 'Budget Dimension 1 Filter';
                    Enabled = BudgetDim1FilterEnable;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(LookUpDimFilter(GLBudgetName."Budget Dimension 1 Code", Text));
                    end;

                    trigger OnValidate()
                    begin
                        BudgetDim1FilterOnAfterValidat;
                    end;
                }
                field(BudgetDim2Filter; BudgetDim2Filter)
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClass(2);
                    Caption = 'Budget Dimension 2 Filter';
                    Enabled = BudgetDim2FilterEnable;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(LookUpDimFilter(GLBudgetName."Budget Dimension 2 Code", Text));
                    end;

                    trigger OnValidate()
                    begin
                        BudgetDim2FilterOnAfterValidat;
                    end;
                }
                field(BudgetDim3Filter; BudgetDim3Filter)
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClass(3);
                    Caption = 'Budget Dimension 3 Filter';
                    Enabled = BudgetDim3FilterEnable;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(LookUpDimFilter(GLBudgetName."Budget Dimension 3 Code", Text));
                    end;

                    trigger OnValidate()
                    begin
                        BudgetDim3FilterOnAfterValidat;
                    end;
                }
                field(BudgetDim4Filter; BudgetDim4Filter)
                {
                    ApplicationArea = All;
                    CaptionClass = GetCaptionClass(4);
                    Caption = 'Budget Dimension 4 Filter';
                    Enabled = BudgetDim4FilterEnable;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(LookUpDimFilter(GLBudgetName."Budget Dimension 4 Code", Text));
                    end;

                    trigger OnValidate()
                    begin
                        BudgetDim4FilterOnAfterValidat;
                    end;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Balance")
            {
                Caption = '&Balance';
                Image = Balance;
                action("Page G/L Balance/Budget")
                {
                    ApplicationArea = All;
                    Caption = 'G/L Balance/B&udget';
                    Image = ChartOfAccounts;

                    trigger OnAction()
                    var
                        GLAccount: Record "G/L Account";
                    begin
                        GLAccount.SetFilter("Budget Filter", BudgetName);
                        Page.Run(Page::"G/L Balance/Budget", GLAccount);
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Copy Budget")
                {
                    ApplicationArea = All;
                    Caption = 'Copy Budget';
                    Ellipsis = true;
                    Image = CopyBudget;
                    RunObject = Report "Copy G/L Budget";
                    Visible = false;
                }
                action("Delete Budget")
                {
                    ApplicationArea = All;
                    Caption = 'Delete Budget';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        DeleteBudget;
                    end;
                }
                separator(Action1102601004)
                {
                    Caption = '';
                }
                action("Export to Excel")
                {
                    ApplicationArea = All;
                    Caption = 'Export to Excel';
                    Ellipsis = true;
                    Image = ExportToExcel;
                    Visible = false;

                    trigger OnAction()
                    var
                        GLBudgetEntry: Record "Workplan Entry";
                    begin
                        GLBudgetEntry.SetFilter("Workplan Code", BudgetName);
                        GLBudgetEntry.SetFilter("Business Unit Code", BusUnitFilter);
                        GLBudgetEntry.SetFilter("G/L Account No.", GLAccFilter);
                        GLBudgetEntry.SetFilter("Global Dimension 1 Code", GlobalDim1Filter);
                        GLBudgetEntry.SetFilter("Global Dimension 2 Code", GlobalDim2Filter);
                        GLBudgetEntry.SetFilter("Budget Dimension 1 Code", BudgetDim1Filter);
                        GLBudgetEntry.SetFilter("Budget Dimension 2 Code", BudgetDim2Filter);
                        GLBudgetEntry.SetFilter("Budget Dimension 3 Code", BudgetDim3Filter);
                        GLBudgetEntry.SetFilter("Budget Dimension 4 Code", BudgetDim4Filter);
                        //TODO Report.Run(Report::Report39005532, true, false, GLBudgetEntry);
                    end;
                }
                action("Import from Excel")
                {
                    ApplicationArea = All;
                    Caption = 'Import from Excel';
                    Ellipsis = true;
                    Image = ImportExcel;
                    Visible = false;

                    trigger OnAction()
                    var
                        ImportBudgetfromExcel: Report "W/P Import Budget from Excel";
                    begin
                        ImportBudgetfromExcel.SetGLBudgetName(BudgetName);
                        ImportBudgetfromExcel.RunModal;
                    end;
                }
                action(CreateBudget)
                {
                    ApplicationArea = All;
                    Caption = 'Create Budget';
                    Image = CreateLedgerBudget;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        BudgetaryControl: Record "Budgetary Control Setup";
                    begin

                        //check if the budget is blocked or not
                        GLBudgetName.TestField(Blocked, false);
                        // Added to load auto form
                        BudgetaryControl.Get();
                        BudgetaryControl.TestField("Current Item Budget");
                        BudgetaryControl.TestField("Current Budget Code");

                        WPBudgetAlloc.Reset;
                        LineNo := 0;

                        if WPBudgetAlloc.Find('+') then begin
                            LineNo := WPBudgetAlloc."Line No.";
                        end;

                        LineNo := LineNo + 1;
                        //Get Current Budget
                        BudgetaryControlSetup.Reset;
                        BudgetaryControlSetup.Get;
                        //Get Current Budget

                        //Get Current Workplan Dimenison
                        Workplan.Reset;
                        Workplan.Get(BudgetName);
                        //Get Current Workplan Dimenison
                        WPBudgetAlloc.Init;
                        WPBudgetAlloc."Line No." := LineNo;
                        WPBudgetAlloc.Name := BudgetName;
                        WPBudgetAlloc."Global Dimension 1 Code" := Workplan."Global Dimension 1 Code";
                        WPBudgetAlloc."Global Dimension 2 Code" := Workplan."Global Dimension 2 Code";
                        WPBudgetAlloc."Analysis Area" := WPBudgetAlloc."analysis area"::"Item and G/L Account";
                        WPBudgetAlloc."Period Type" := WPBudgetAlloc."period type"::Monthly;
                        WPBudgetAlloc."Current G/L Budget" := BudgetaryControl."Current Budget Code";
                        WPBudgetAlloc."Current Item Budget" := BudgetaryControl."Current Item Budget";
                        WPBudgetAlloc."Start Date" := BudgetaryControl."Current Budget Start Date";
                        WPBudgetAlloc."End Date" := BudgetaryControl."Current Budget End Date";

                        WPBudgetAlloc.Insert;
                        Page.Run(Page::"Workplan Budget Creation", WPBudgetAlloc);
                        // END to load auto form
                    end;
                }
                separator(Action1102601007)
                {
                }
                action("Reverse Lines and Columns")
                {
                    ApplicationArea = All;
                    Caption = 'Reverse Lines and Columns';
                    Image = Undo;

                    trigger OnAction()
                    var
                        TempDimCode: Text[30];
                    begin
                        TempDimCode := ColumnDimCode;
                        ColumnDimCode := LineDimCode;
                        LineDimCode := TempDimCode;
                        ValidateLineDimCode;
                        ValidateColumnDimCode;

                        MATRIX_GenerateColumnCaptions(Matrix_step::First);
                        UpdateMatrixSubform;
                    end;
                }
            }
            action("Next Period")
            {
                ApplicationArea = All;
                Caption = 'Next Period';
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    if (LineDimOption = Linedimoption::Period) or (ColumnDimOption = Columndimoption::Period) then
                        exit;
                    //TODO  FindPeriod('>');
                    CurrPage.Update;
                    UpdateMatrixSubform;
                end;
            }
            action("Previous Period")
            {
                ApplicationArea = All;
                Caption = 'Previous Period';
                Image = PreviousRecord;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    if (LineDimOption = Linedimoption::Period) or (ColumnDimOption = Columndimoption::Period) then
                        exit;
                    //TODO FindPeriod('<');
                    CurrPage.Update;
                    UpdateMatrixSubform;
                end;
            }
            action("Previous Set")
            {
                ApplicationArea = All;
                Caption = 'Previous Set';
                Image = PreviousSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Previous Set';

                trigger OnAction()
                begin
                    MATRIX_GenerateColumnCaptions(Matrix_step::Previous);
                    UpdateMatrixSubform;
                end;
            }
            action("Previous Column")
            {
                ApplicationArea = All;
                Caption = 'Previous Column';
                Image = PreviousRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    MATRIX_GenerateColumnCaptions(Matrix_step::PreviousColumn);
                    UpdateMatrixSubform;
                end;
            }
            action("Next Column")
            {
                ApplicationArea = All;
                Caption = 'Next Column';
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    MATRIX_GenerateColumnCaptions(Matrix_step::NextColumn);
                    UpdateMatrixSubform;
                end;
            }
            action("Next Set")
            {
                ApplicationArea = All;
                Caption = 'Next Set';
                Image = NextSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Next Set';

                trigger OnAction()
                begin
                    MATRIX_GenerateColumnCaptions(Matrix_step::Next);
                    UpdateMatrixSubform;
                end;
            }
        }
    }

    trigger OnInit()
    begin
        BudgetDim4FilterEnable := true;
        BudgetDim3FilterEnable := true;
        BudgetDim2FilterEnable := true;
        BudgetDim1FilterEnable := true;
        PeriodTypeEnable := true;
        GlobalDim2FilterEnable := true;
        GlobalDim1FilterEnable := true;
    end;

    trigger OnOpenPage()
    var
        GLAcc: Record "Workplan Activities";
        MATRIX_Step: Option First,Previous,Same,Next;
    begin
        if GLAccBudgetBuf.GetFilter("Global Dimension 1 Filter") <> '' then
            GlobalDim1Filter := GLAccBudgetBuf.GetFilter("Global Dimension 1 Filter");
        if GLAccBudgetBuf.GetFilter("Global Dimension 2 Filter") <> '' then
            GlobalDim2Filter := GLAccBudgetBuf.GetFilter("Global Dimension 2 Filter");

        GLSetup.Get;

        GlobalDim1FilterEnable :=
          (GLSetup."Global Dimension 1 Code" <> '') and
          (GLAccBudgetBuf.GetFilter("Global Dimension 1 Filter") = '');
        GlobalDim2FilterEnable :=
          (GLSetup."Global Dimension 2 Code" <> '') and
          (GLAccBudgetBuf.GetFilter("Global Dimension 2 Filter") = '');

        ValidateBudgetName;
        LineDimCode := '';
        if LineDimCode = '' then
            LineDimCode := GLAcc.TableCaption;
        if ColumnDimCode = '' then
            ColumnDimCode := Text001;

        LineDimOption := DimCodeToOption(LineDimCode);
        ColumnDimOption := DimCodeToOption(ColumnDimCode);

        if (NewBudgetName <> '') and (NewBudgetName <> BudgetName) then begin
            BudgetName := NewBudgetName;
            ValidateBudgetName;
            ValidateLineDimCode;
            ValidateColumnDimCode;
        end;

        //TODO FindPeriod('');
        MATRIX_GenerateColumnCaptions(Matrix_step::First);

        UpdateMatrixSubform;
    end;

    var
        GLSetup: Record "General Ledger Setup";
        GLAccBudgetBuf: Record "Workplan Budget Buffer";
        GLBudgetName: Record Workplan;
        PrevGLBudgetName: Record Workplan;
        MATRIX_MatrixRecords: array[12] of Record "Dimension Code Buffer";
        MATRIX_CaptionSet: array[32] of Text[80];
        MATRIX_CaptionRange: Text[80];
        FirstColumn: Text[80];
        LastColumn: Text[80];
        MATRIX_PrimKeyFirstCaptionInCu: Text[80];
        MATRIX_CurrentNoOfColumns: Integer;
        Text001: label 'Period';
        Text003: label 'Do you want to delete the budget entries shown?';
        Text004: label 'DEFAULT';
        Text005: label 'Default budget';
        Text006: label '%1 is not a valid line definition.';
        Text007: label '%1 is not a valid column definition.';
        Text008: label '1,6,,Budget Dimension 1 Filter';
        Text009: label '1,6,,Budget Dimension 2 Filter';
        Text010: label '1,6,,Budget Dimension 3 Filter';
        Text011: label '1,6,,Budget Dimension 4 Filter';
        MATRIX_Step: Option First,Previous,Same,Next,PreviousColumn,NextColumn;
        BudgetName: Code[70];
        NewBudgetName: Code[70];
        LineDimOption: Option "G/L Account",Period,"Business Unit","Global Dimension 1","Global Dimension 2","Budget Dimension 1","Budget Dimension 2","Budget Dimension 3","Budget Dimension 4",Workplan;
        ColumnDimOption: Option "G/L Account",Period,"Business Unit","Global Dimension 1","Global Dimension 2","Budget Dimension 1","Budget Dimension 2","Budget Dimension 3","Budget Dimension 4",Workplan;
        LineDimCode: Text[30];
        ColumnDimCode: Text[30];
        PeriodType: Option Day,Week,Month,Quarter,Year,"Accounting Period";
        RoundingFactor: Option "None","1","1000","1000000";
        ShowColumnName: Boolean;
        DateFilter: Text[30];
        InternalDateFilter: Text[30];
        BusUnitFilter: Code[250];
        GLAccFilter: Code[250];
        GlobalDim1Filter: Code[250];
        GlobalDim2Filter: Code[250];
        BudgetDim1Filter: Code[250];
        BudgetDim2Filter: Code[250];
        BudgetDim3Filter: Code[250];
        BudgetDim4Filter: Code[250];
        [InDataSet]
        GlobalDim1FilterEnable: Boolean;
        [InDataSet]
        GlobalDim2FilterEnable: Boolean;
        [InDataSet]
        PeriodTypeEnable: Boolean;
        [InDataSet]
        BudgetDim1FilterEnable: Boolean;
        [InDataSet]
        BudgetDim2FilterEnable: Boolean;
        [InDataSet]
        BudgetDim3FilterEnable: Boolean;
        [InDataSet]
        BudgetDim4FilterEnable: Boolean;
        WPBudgetAlloc: Record "Procur. Plan Budget Allocation";
        LineNo: Integer;
        BudgetaryControlSetup: Record "Budgetary Control Setup";
        Workplan: Record Workplan;


    procedure MATRIX_GenerateColumnCaptions(MATRIX_SetWanted: Option First,Previous,Same,Next,PreviousColumn,NextColumn)
    var
        MATRIX_PeriodRecords: array[32] of Record Date;
        BusUnit: Record "Business Unit";
        GLAccount: Record "Workplan Activities";
        MatrixMgt: Codeunit "WP Matrix Management";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        CurrentMatrixRecordOrdinal: Integer;
        i: Integer;
    begin
        Clear(MATRIX_CaptionSet);
        CurrentMatrixRecordOrdinal := 1;
        Clear(MATRIX_MatrixRecords);
        FirstColumn := '';
        LastColumn := '';
        MATRIX_CurrentNoOfColumns := 12;

        if ColumnDimCode = '' then
            exit;

        case ColumnDimCode of
            Text001:  // Period
                begin
                    MatrixMgt.GeneratePeriodMatrixData(
                      MATRIX_SetWanted, MATRIX_CurrentNoOfColumns, ShowColumnName,
                      PeriodType, DateFilter, MATRIX_PrimKeyFirstCaptionInCu,
                      MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrentNoOfColumns, MATRIX_PeriodRecords);
                    for i := 1 to MATRIX_CurrentNoOfColumns do begin
                        MATRIX_MatrixRecords[i]."Period Start" := MATRIX_PeriodRecords[i]."Period Start";
                        MATRIX_MatrixRecords[i]."Period End" := MATRIX_PeriodRecords[i]."Period End";
                    end;
                    FirstColumn := Format(MATRIX_PeriodRecords[1]."Period Start");
                    LastColumn := Format(MATRIX_PeriodRecords[MATRIX_CurrentNoOfColumns]."Period End");
                    PeriodTypeEnable := true;
                end;
            GLAccount.TableCaption:
                begin
                    Clear(MATRIX_CaptionSet);
                    RecRef.GetTable(GLAccount);
                    RecRef.SetTable(GLAccount);
                    if GLAccFilter <> '' then begin
                        FieldRef := RecRef.FieldIndex(1);
                        FieldRef.SetFilter(GLAccFilter);
                    end;
                    MatrixMgt.GenerateMatrixData(
                      RecRef, MATRIX_SetWanted, 12, 1,
                      MATRIX_PrimKeyFirstCaptionInCu, MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrentNoOfColumns);
                    for i := 1 to MATRIX_CurrentNoOfColumns do
                        MATRIX_MatrixRecords[i].Code := CopyStr(MATRIX_CaptionSet[i], 1, MaxStrLen(MATRIX_MatrixRecords[i].Code));
                    if ShowColumnName then
                        MatrixMgt.GenerateMatrixData(
                          RecRef, Matrix_setwanted::Same, 12, GLAccount.FieldNo("Activity Code"),
                          MATRIX_PrimKeyFirstCaptionInCu, MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrentNoOfColumns);
                end;


            BusUnit.TableCaption:
                begin
                    Clear(MATRIX_CaptionSet);
                    RecRef.GetTable(BusUnit);
                    RecRef.SetTable(BusUnit);
                    if BusUnitFilter <> '' then begin
                        FieldRef := RecRef.FieldIndex(1);
                        FieldRef.SetFilter(BusUnitFilter);
                    end;
                    MatrixMgt.GenerateMatrixData(
                      RecRef, MATRIX_SetWanted, 12, 1,
                      MATRIX_PrimKeyFirstCaptionInCu, MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrentNoOfColumns);
                    for i := 1 to MATRIX_CurrentNoOfColumns do
                        MATRIX_MatrixRecords[i].Code := MATRIX_CaptionSet[i];
                    if ShowColumnName then
                        MatrixMgt.GenerateMatrixData(
                          RecRef, Matrix_setwanted::Same, 12, BusUnit.FieldNo(Name),
                          MATRIX_PrimKeyFirstCaptionInCu, MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrentNoOfColumns);
                end;
            GLSetup."Global Dimension 1 Code":
                begin
                    MatrixMgt.SetDimColumnSet(
                      GLSetup."Global Dimension 1 Code",
                      GlobalDim1Filter, MATRIX_SetWanted, MATRIX_PrimKeyFirstCaptionInCu, FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns);
                    MatrixMgt.DimToCaptions(
                      MATRIX_CaptionSet, MATRIX_MatrixRecords, ColumnDimCode,
                      FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns, ShowColumnName, MATRIX_CaptionRange, false);
                end;
            GLSetup."Global Dimension 2 Code":
                begin
                    MatrixMgt.SetDimColumnSet(
                      GLSetup."Global Dimension 2 Code",
                      GlobalDim2Filter, MATRIX_SetWanted, MATRIX_PrimKeyFirstCaptionInCu, FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns);
                    MatrixMgt.DimToCaptions(
                      MATRIX_CaptionSet, MATRIX_MatrixRecords, ColumnDimCode,
                      FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns, ShowColumnName, MATRIX_CaptionRange, false);
                end;
            GLBudgetName."Budget Dimension 1 Code":
                begin
                    MatrixMgt.SetDimColumnSet(
                      GLBudgetName."Budget Dimension 1 Code",
                      BudgetDim1Filter, MATRIX_SetWanted, MATRIX_PrimKeyFirstCaptionInCu, FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns);
                    MatrixMgt.DimToCaptions(
                      MATRIX_CaptionSet, MATRIX_MatrixRecords, ColumnDimCode,
                      FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns, ShowColumnName, MATRIX_CaptionRange, false);
                end;
            GLBudgetName."Budget Dimension 2 Code":
                begin
                    MatrixMgt.SetDimColumnSet(
                      GLBudgetName."Budget Dimension 2 Code",
                      BudgetDim2Filter, MATRIX_SetWanted, MATRIX_PrimKeyFirstCaptionInCu, FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns);
                    MatrixMgt.DimToCaptions(
                      MATRIX_CaptionSet, MATRIX_MatrixRecords, ColumnDimCode,
                      FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns, ShowColumnName, MATRIX_CaptionRange, false);
                end;
            GLBudgetName."Budget Dimension 3 Code":
                begin
                    MatrixMgt.SetDimColumnSet(
                      GLBudgetName."Budget Dimension 3 Code",
                      BudgetDim3Filter, MATRIX_SetWanted, MATRIX_PrimKeyFirstCaptionInCu, FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns);
                    MatrixMgt.DimToCaptions(
                      MATRIX_CaptionSet, MATRIX_MatrixRecords, ColumnDimCode,
                      FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns, ShowColumnName, MATRIX_CaptionRange, false);
                end;
            GLBudgetName."Budget Dimension 4 Code":
                begin
                    MatrixMgt.SetDimColumnSet(
                      GLBudgetName."Budget Dimension 4 Code",
                      BudgetDim4Filter, MATRIX_SetWanted, MATRIX_PrimKeyFirstCaptionInCu, FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns);
                    MatrixMgt.DimToCaptions(
                      MATRIX_CaptionSet, MATRIX_MatrixRecords, ColumnDimCode,
                      FirstColumn, LastColumn, MATRIX_CurrentNoOfColumns, ShowColumnName, MATRIX_CaptionRange, false);
                end;
        end;
    end;

    local procedure DimCodeToOption(DimCode: Text[30]): Integer
    var
        BusUnit: Record "Business Unit";
        GLAcc: Record "Workplan Activities";
    begin
        case DimCode of
            '':
                exit(-1);
            GLAcc.TableCaption:
                exit(9);
            Text001:
                exit(1);
            BusUnit.TableCaption:
                exit(2);
            GLSetup."Global Dimension 1 Code":
                exit(3);
            GLSetup."Global Dimension 2 Code":
                exit(4);
            GLBudgetName."Budget Dimension 1 Code":
                exit(5);
            GLBudgetName."Budget Dimension 2 Code":
                exit(6);
            GLBudgetName."Budget Dimension 3 Code":
                exit(7);
            GLBudgetName."Budget Dimension 4 Code":
                exit(8);
            else
                exit(-1);
        end;
    end;

    //TODO local procedure FindPeriod(SearchText: Code[10])
    // var
    //     GLAcc: Record "Workplan Activities";
    //     Calendar: Record Date;
    //     PeriodFormMgt: Codeunit "Period Form Lines Mgt."
    // begin
    //     if DateFilter <> '' then begin
    //         Calendar.SetFilter("Period Start", DateFilter);
    //         if not PeriodFormMgt.FindDate('+', Calendar, PeriodType) then
    //             PeriodFormMgt.FindDate('+', Calendar, Periodtype::Day);
    //         Calendar.SetRange("Period Start");
    //     end;
    //     PeriodFormMgt.FindDate(SearchText, Calendar, PeriodType);
    //     GLAcc.SetRange("Date Filter", Calendar."Period Start", Calendar."Period End");
    //     if GLAcc.GetRangeMin("Date Filter") = GLAcc.GetRangemax("Date Filter") then
    //         GLAcc.SetRange("Date Filter", GLAcc.GetRangeMin("Date Filter"));
    //     InternalDateFilter := GLAcc.GetFilter("Date Filter");
    //     if (LineDimOption <> Linedimoption::Period) and (ColumnDimOption <> Columndimoption::Period) then
    //         DateFilter := InternalDateFilter;
    // end;

    local procedure GetDimSelection(OldDimSelCode: Text[30]): Text[30]
    var
        GLAcc: Record "Workplan Activities";
        BusUnit: Record "Business Unit";
        DimSelection: Page "Dimension Selection";
    begin
        DimSelection.InsertDimSelBuf(false, GLAcc.TableCaption, GLAcc.TableCaption);
        DimSelection.InsertDimSelBuf(false, BusUnit.TableCaption, BusUnit.TableCaption);
        DimSelection.InsertDimSelBuf(false, Text001, Text001);
        if GLSetup."Global Dimension 1 Code" <> '' then
            DimSelection.InsertDimSelBuf(false, GLSetup."Global Dimension 1 Code", '');
        if GLSetup."Global Dimension 2 Code" <> '' then
            DimSelection.InsertDimSelBuf(false, GLSetup."Global Dimension 2 Code", '');
        if GLBudgetName."Budget Dimension 1 Code" <> '' then
            DimSelection.InsertDimSelBuf(false, GLBudgetName."Budget Dimension 1 Code", '');
        if GLBudgetName."Budget Dimension 2 Code" <> '' then
            DimSelection.InsertDimSelBuf(false, GLBudgetName."Budget Dimension 2 Code", '');
        if GLBudgetName."Budget Dimension 3 Code" <> '' then
            DimSelection.InsertDimSelBuf(false, GLBudgetName."Budget Dimension 3 Code", '');
        if GLBudgetName."Budget Dimension 4 Code" <> '' then
            DimSelection.InsertDimSelBuf(false, GLBudgetName."Budget Dimension 4 Code", '');

        DimSelection.LookupMode := true;
        if DimSelection.RunModal = Action::LookupOK then
            exit(DimSelection.GetDimSelCode);

        exit(OldDimSelCode);
    end;

    local procedure LookUpDimFilter(Dim: Code[20]; var Text: Text[250]): Boolean
    var
        DimVal: Record "Dimension Value";
        DimValList: Page "Dimension Value List";
    begin
        if Dim = '' then
            exit(false);
        DimValList.LookupMode(true);
        DimVal.SetRange("Dimension Code", Dim);
        DimValList.SetTableview(DimVal);
        if DimValList.RunModal = Action::LookupOK then begin
            DimValList.GetRecord(DimVal);
            Text := DimValList.GetSelectionFilter;
        end;
        exit(true);
    end;

    local procedure DeleteBudget()
    var
        GLBudgetEntry: Record "Workplan Entry";
        UpdateAnalysisView: Codeunit "Update Analysis View";
    begin
        if Confirm(Text003) then begin

            GLBudgetEntry.SetRange(GLBudgetEntry."Workplan Code", BudgetName);
            if BusUnitFilter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."Business Unit Code", BusUnitFilter);
            if GLAccFilter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."G/L Account No.", GLAccFilter);
            if DateFilter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry.Date, DateFilter);
            if GlobalDim1Filter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."Global Dimension 1 Code", GlobalDim1Filter);
            if GlobalDim2Filter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."Global Dimension 2 Code", GlobalDim2Filter);
            if BudgetDim1Filter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."Budget Dimension 1 Code", BudgetDim1Filter);
            if BudgetDim2Filter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."Budget Dimension 2 Code", BudgetDim2Filter);
            if BudgetDim3Filter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."Budget Dimension 3 Code", BudgetDim3Filter);
            if BudgetDim4Filter <> '' then
                GLBudgetEntry.SetFilter(GLBudgetEntry."Budget Dimension 4 Code", BudgetDim4Filter);
            GLBudgetEntry.SetCurrentkey(GLBudgetEntry."Entry No.");
            if GLBudgetEntry.FindFirst then
                UpdateAnalysisView.SetLastBudgetEntryNo(GLBudgetEntry."Entry No." - 1);
            GLBudgetEntry.SetCurrentkey(GLBudgetEntry."Workplan Code");
            GLBudgetEntry.DeleteAll(true);
        end;
    end;

    local procedure ValidateBudgetName()
    begin

        GLBudgetName."Workplan Code" := BudgetName;
        if not GLBudgetName.Find('=<>') then begin
            GLBudgetName.Init;
            GLBudgetName."Workplan Code" := Text004;
            GLBudgetName."Workplan Description" := Text005;
            GLBudgetName.Insert;
        end;
        BudgetName := GLBudgetName."Workplan Code";
        GLAccBudgetBuf.SetRange("Budget Filter", BudgetName);
        if PrevGLBudgetName."Workplan Code" <> '' then begin
            if GLBudgetName."Budget Dimension 1 Code" <> PrevGLBudgetName."Budget Dimension 1 Code" then
                BudgetDim1Filter := '';
            if GLBudgetName."Budget Dimension 2 Code" <> PrevGLBudgetName."Budget Dimension 2 Code" then
                BudgetDim2Filter := '';
            if GLBudgetName."Budget Dimension 3 Code" <> PrevGLBudgetName."Budget Dimension 3 Code" then
                BudgetDim3Filter := '';
            if GLBudgetName."Budget Dimension 4 Code" <> PrevGLBudgetName."Budget Dimension 4 Code" then
                BudgetDim4Filter := '';
        end;
        GLAccBudgetBuf.SetFilter("Budget Dimension 1 Filter", BudgetDim1Filter);
        GLAccBudgetBuf.SetFilter("Budget Dimension 2 Filter", BudgetDim2Filter);
        GLAccBudgetBuf.SetFilter("Budget Dimension 3 Filter", BudgetDim3Filter);
        GLAccBudgetBuf.SetFilter("Budget Dimension 4 Filter", BudgetDim4Filter);
        BudgetDim1FilterEnable := (GLBudgetName."Budget Dimension 1 Code" <> '');
        BudgetDim2FilterEnable := (GLBudgetName."Budget Dimension 2 Code" <> '');
        BudgetDim3FilterEnable := (GLBudgetName."Budget Dimension 3 Code" <> '');
        BudgetDim4FilterEnable := (GLBudgetName."Budget Dimension 4 Code" <> '');

        PrevGLBudgetName := GLBudgetName;
    end;

    local procedure ValidateLineDimCode()
    var
        BusUnit: Record "Business Unit";
        GLAcc: Record "Workplan Activities";
    begin
        if (UpperCase(LineDimCode) <> UpperCase(GLAcc.TableCaption)) and
           (UpperCase(LineDimCode) <> UpperCase(BusUnit.TableCaption)) and
           (UpperCase(LineDimCode) <> UpperCase(Text001)) and
           (UpperCase(LineDimCode) <> GLBudgetName."Budget Dimension 1 Code") and
           (UpperCase(LineDimCode) <> GLBudgetName."Budget Dimension 2 Code") and
           (UpperCase(LineDimCode) <> GLBudgetName."Budget Dimension 3 Code") and
           (UpperCase(LineDimCode) <> GLBudgetName."Budget Dimension 4 Code") and
           (UpperCase(LineDimCode) <> GLSetup."Global Dimension 1 Code") and
           (UpperCase(LineDimCode) <> GLSetup."Global Dimension 2 Code") and
           (LineDimCode <> '')
        then begin
            Message(Text006, LineDimCode);
            LineDimCode := '';
        end;
        LineDimOption := DimCodeToOption(LineDimCode);
        DateFilter := InternalDateFilter;
        if (LineDimOption <> Linedimoption::Period) and (ColumnDimOption <> Columndimoption::Period) then begin
            DateFilter := InternalDateFilter;
            if StrPos(DateFilter, '&') > 1 then
                DateFilter := CopyStr(DateFilter, 1, StrPos(DateFilter, '&') - 1);
        end else
            DateFilter := '';
    end;

    local procedure ValidateColumnDimCode()
    var
        BusUnit: Record "Business Unit";
        GLAcc: Record "Workplan Activities";
    begin
        if (UpperCase(ColumnDimCode) <> UpperCase(GLAcc.TableCaption)) and
           (UpperCase(ColumnDimCode) <> UpperCase(BusUnit.TableCaption)) and
           (UpperCase(ColumnDimCode) <> UpperCase(Text001)) and
           (UpperCase(ColumnDimCode) <> GLBudgetName."Budget Dimension 1 Code") and
           (UpperCase(ColumnDimCode) <> GLBudgetName."Budget Dimension 2 Code") and
           (UpperCase(ColumnDimCode) <> GLBudgetName."Budget Dimension 3 Code") and
           (UpperCase(ColumnDimCode) <> GLBudgetName."Budget Dimension 4 Code") and
           (UpperCase(ColumnDimCode) <> GLSetup."Global Dimension 1 Code") and
           (UpperCase(ColumnDimCode) <> GLSetup."Global Dimension 2 Code") and
           (ColumnDimCode <> '')
        then begin
            Message(Text007, ColumnDimCode);
            ColumnDimCode := '';
        end;
        ColumnDimOption := DimCodeToOption(ColumnDimCode);
        DateFilter := InternalDateFilter;
        if (LineDimOption <> Linedimoption::Period) and (ColumnDimOption <> Columndimoption::Period) then begin
            DateFilter := InternalDateFilter;
            if StrPos(DateFilter, '&') > 1 then
                DateFilter := CopyStr(DateFilter, 1, StrPos(DateFilter, '&') - 1);
        end else
            DateFilter := '';
    end;

    local procedure GetCaptionClass(BudgetDimType: Integer): Text[250]
    begin
        if GLBudgetName."Workplan Code" <> BudgetName then
            GLBudgetName.Get(BudgetName);
        case BudgetDimType of
            1:
                begin
                    if GLBudgetName."Budget Dimension 1 Code" <> '' then
                        exit('1,6,' + GLBudgetName."Budget Dimension 1 Code");

                    exit(Text008);
                end;
            2:
                begin
                    if GLBudgetName."Budget Dimension 2 Code" <> '' then
                        exit('1,6,' + GLBudgetName."Budget Dimension 2 Code");

                    exit(Text009);
                end;
            3:
                begin
                    if GLBudgetName."Budget Dimension 3 Code" <> '' then
                        exit('1,6,' + GLBudgetName."Budget Dimension 3 Code");

                    exit(Text010);
                end;
            4:
                begin
                    if GLBudgetName."Budget Dimension 4 Code" <> '' then
                        exit('1,6,' + GLBudgetName."Budget Dimension 4 Code");

                    exit(Text011);
                end;
        end;
    end;


    procedure SetBudgetName(NextBudgetName: Code[30])
    begin
        NewBudgetName := NextBudgetName;
    end;


    procedure SetGLAccountFilter(NewGLAccFilter: Code[250])
    begin
        GLAccFilter := NewGLAccFilter;
        GLAccFilterOnAfterValidate;
    end;


    procedure UpdateMatrixSubform()
    begin
        CurrPage.MatrixForm.Page.Load(
          MATRIX_CaptionSet, MATRIX_MatrixRecords, MATRIX_CurrentNoOfColumns, LineDimCode,
          LineDimOption, ColumnDimOption, GlobalDim1Filter, GlobalDim2Filter, BudgetDim1Filter,
          BudgetDim2Filter, BudgetDim3Filter, BudgetDim4Filter, GLBudgetName, DateFilter,
          GLAccFilter, RoundingFactor, PeriodType);

        CurrPage.Update;
    end;

    local procedure LineDimCodeOnAfterValidate()
    begin
        UpdateMatrixSubform;
    end;

    local procedure ColumnDimCodeOnAfterValidate()
    begin
        UpdateMatrixSubform;
    end;

    local procedure PeriodTypeOnAfterValidate()
    var
        MATRIX_Step: Option First,Previous,Same,Next;
    begin
        if ColumnDimOption = Columndimoption::Period then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure GLAccFilterOnAfterValidate()
    begin
        GLAccBudgetBuf.SetFilter("G/L Account Filter", GLAccFilter);
        if ColumnDimOption = Columndimoption::"G/L Account" then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure GlobalDim2FilterOnAfterValidat()
    begin
        GLAccBudgetBuf.SetFilter("Global Dimension 2 Filter", GlobalDim2Filter);
        if ColumnDimOption = Columndimoption::"Global Dimension 2" then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure GlobalDim1FilterOnAfterValidat()
    begin
        GLAccBudgetBuf.SetFilter("Global Dimension 1 Filter", GlobalDim1Filter);
        if ColumnDimOption = Columndimoption::"Global Dimension 1" then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure BudgetDim2FilterOnAfterValidat()
    begin
        GLAccBudgetBuf.SetFilter("Budget Dimension 2 Filter", BudgetDim2Filter);
        if ColumnDimOption = Columndimoption::"Budget Dimension 2" then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure BudgetDim1FilterOnAfterValidat()
    begin
        GLAccBudgetBuf.SetFilter("Budget Dimension 1 Filter", BudgetDim1Filter);
        if ColumnDimOption = Columndimoption::"Budget Dimension 1" then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure BudgetDim4FilterOnAfterValidat()
    begin
        GLAccBudgetBuf.SetFilter("Budget Dimension 4 Filter", BudgetDim4Filter);
        if ColumnDimOption = Columndimoption::"Budget Dimension 4" then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure BudgetDim3FilterOnAfterValidat()
    begin
        GLAccBudgetBuf.SetFilter("Budget Dimension 3 Filter", BudgetDim3Filter);
        if ColumnDimOption = Columndimoption::"Budget Dimension 3" then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure DateFilterOnAfterValidate()
    begin
        if ColumnDimOption = Columndimoption::Period then
            MATRIX_GenerateColumnCaptions(Matrix_step::First);
        UpdateMatrixSubform;
    end;

    local procedure ShowColumnNameOnPush()
    var
        MATRIX_Step: Option First,Previous,Same,Next;
    begin
        MATRIX_GenerateColumnCaptions(Matrix_step::Same);
        UpdateMatrixSubform;
    end;
}

