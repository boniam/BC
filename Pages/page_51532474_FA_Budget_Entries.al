#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532474 "FA Budget Entries"
{
    Caption = 'FA Budget Entries';
    // DataCaptionExpression = GetCaption;
    DelayedInsert = true;
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "FA Budget Entry";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Budget Name"; Rec."Budget Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("FA No."; Rec."FA No.")
                {
                    ApplicationArea = All;
                }
                field("FA Posting Type"; Rec."FA Posting Type")
                {
                    ApplicationArea = All;
                }
                field("Depreciation Book Code"; Rec."Depreciation Book Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Enabled = "Global Dimension 1 CodeEnable";
                    Visible = "Global Dimension 1 CodeVisible";
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Enabled = "Global Dimension 2 CodeEnable";
                    Visible = "Global Dimension 2 CodeVisible";
                }
                field("Budget Dimension 1 Code"; Rec."Budget Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Enabled = "Budget Dimension 1 CodeEnable";
                    Visible = "Budget Dimension 1 CodeVisible";
                }
                field("Budget Dimension 2 Code"; Rec."Budget Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Enabled = "Budget Dimension 2 CodeEnable";
                    Visible = "Budget Dimension 2 CodeVisible";
                }
                field("Budget Dimension 3 Code"; Rec."Budget Dimension 3 Code")
                {
                    ApplicationArea = All;
                    Enabled = "Budget Dimension 3 CodeEnable";
                    Visible = "Budget Dimension 3 CodeVisible";
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Cost Amount"; Rec."Cost Amount")
                {
                    ApplicationArea = All;
                }
                field("Sales Amount"; Rec."Sales Amount")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("<Action23>")
            {
                Caption = 'Ent&ry';
                Image = Entry;
                action("<Action24>")
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions;
                        CurrPage.SaveRecord;
                    end;
                }
                action("Update Global Budget")
                {
                    ApplicationArea = All;
                    Caption = 'Update Global Budget';
                    Image = CopyLedgerToBudget;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = false;

                    trigger OnAction()
                    var
                        FixedAssetsDet: Record "Fixed Asset";
                        FAPostingGRP: Record "FA Posting Group";
                        BudgetGl: Code[20];
                        FixedAssetsDep: Record "FA Depreciation Book";
                    begin
                        if Rec."Transferred to budget" <> false then Error('Budget Line already transferred to budget');
                        BudgetEntry.Init;
                        BudgetEntry."Entry No." := 0;
                        BudgetEntry."Budget Name" := Rec."Budget Name";
                        BudgetEntry.Date := Rec.Date;
                        FixedAssetsDet.Reset;
                        FixedAssetsDet.SetRange(FixedAssetsDet."No.", Rec."FA No.");
                        FixedAssetsDet.FindSet;
                        begin
                            FixedAssetsDep.Reset;
                            FixedAssetsDep.SetRange(FixedAssetsDep."FA No.", Rec."FA No.");
                            FixedAssetsDep.FindSet;
                            FAPostingGRP.Reset;
                            FAPostingGRP.SetRange(FAPostingGRP.Code, FixedAssetsDep."FA Posting Group");
                            FAPostingGRP.FindSet;
                            if Rec."FA Posting Type" = Rec."fa posting type"::Maintenance then begin
                                BudgetGl := FAPostingGRP."Maintenance Expense Account";
                                if BudgetGl = '' then
                                    Error('Ensure Fixed Asset No %1 has the Maintenance G/L Account', Rec."FA No.");
                            end
                            else if Rec."FA Posting Type" = Rec."fa posting type"::"Acquisition Cost" then begin
                                BudgetGl := FAPostingGRP."Acquisition Cost Account";
                                if BudgetGl = '' then
                                    Error('Ensure Fixed Asset No %1 has the Acquisition G/L Account', Rec."FA No.");
                            end
                            //To Accomodate any Additional Item under Custom 1 and Custom 2
                            else if Rec."FA Posting Type" = Rec."fa posting type"::Maintenance then begin
                                BudgetGl := FAPostingGRP."Custom 2 Account";
                                if BudgetGl = '' then
                                    Error('Ensure Fixed Asset No %1 has the %2 G/L Account', Rec."FA No.",
                                   FAPostingGRP."Custom 1 Account");
                            end
                            else if Rec."FA Posting Type" = Rec."fa posting type"::Maintenance then begin
                                BudgetGl := FAPostingGRP."Custom 2 Account";
                                if BudgetGl = '' then
                                    Error('Ensure Fixed Asset No %1 has the %2 G/L Account', Rec."FA No.",
                                    FAPostingGRP."Custom 1 Account");
                            end;
                        end;

                        BudgetEntry."G/L Account No." := BudgetGl;
                        BudgetEntry.Amount := Rec."Cost Amount";
                        BudgetEntry."Global Dimension 1 Code" := Rec."Global Dimension 1 Code";
                        BudgetEntry."Global Dimension 2 Code" := Rec."Global Dimension 2 Code";
                        BudgetEntry.Insert(true);

                        Message('G/L budget updated successfully');
                        Rec."Transferred to budget" := true;
                        Rec.Modify;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Entry No." <> 0 then
            if Rec."Dimension Set ID" <> xRec."Dimension Set ID" then
                LowestModifiedEntryNo := Rec."Entry No.";
    end;

    trigger OnClosePage()
    var
        UpdateItemAnalysisView: Codeunit "Update Item Analysis View";
    begin
        if LowestModifiedEntryNo < 2147483647 then
            UpdateItemAnalysisView.SetLastBudgetEntryNo(LowestModifiedEntryNo - 1);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        if Rec."Entry No." < LowestModifiedEntryNo then
            LowestModifiedEntryNo := Rec."Entry No.";
        exit(true);
    end;

    trigger OnInit()
    begin
        "Budget Dimension 3 CodeEnable" := true;
        "Budget Dimension 2 CodeEnable" := true;
        "Budget Dimension 1 CodeEnable" := true;
        "Global Dimension 2 CodeEnable" := true;
        "Global Dimension 1 CodeEnable" := true;
        "Budget Dimension 3 CodeVisible" := true;
        "Budget Dimension 2 CodeVisible" := true;
        "Budget Dimension 1 CodeVisible" := true;
        "Global Dimension 2 CodeVisible" := true;
        "Global Dimension 1 CodeVisible" := true;
        LowestModifiedEntryNo := 2147483647;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if Rec."Entry No." < LowestModifiedEntryNo then
            LowestModifiedEntryNo := Rec."Entry No.";
        exit(true);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //"Budget Name" := GETRANGEMIN("Budget Name");
        if BudgetaryControl.Get then
            Rec."Budget Name" := BudgetaryControl."Current Budget Code";
        //"Analysis Area" := GETRANGEMIN("Analysis Area");
        //IF (faBudgetName.Name <> "Budget Name") THEN
        //  faBudgetName.GET("Analysis Area","Budget Name");

        if Rec.GetFilter(Rec."FA No.") <> '' then
            Rec."FA No." := GetFirstItem(Rec.GetFilter(Rec."FA No."));
        Rec.Date := GetFirstDate(Rec.GetFilter(Rec.Date));
        Rec."User ID" := UserId;

        if Rec.GetFilter(Rec."Global Dimension 1 Code") <> '' then
            Rec."Global Dimension 1 Code" :=
              GetFirstDimValue(GLSetup."Global Dimension 1 Code", Rec.GetFilter(Rec."Global Dimension 1 Code"));

        if Rec.GetFilter(Rec."Global Dimension 2 Code") <> '' then
            Rec."Global Dimension 2 Code" :=
              GetFirstDimValue(GLSetup."Global Dimension 2 Code", Rec.GetFilter(Rec."Global Dimension 2 Code"));

        if Rec.GetFilter(Rec."Budget Dimension 1 Code") <> '' then
            Rec."Budget Dimension 1 Code" :=
              GetFirstDimValue(faBudgetName."Budget Dimension 1 Code", Rec.GetFilter(Rec."Budget Dimension 1 Code"));

        if Rec.GetFilter(Rec."Budget Dimension 2 Code") <> '' then
            Rec."Budget Dimension 2 Code" :=
              GetFirstDimValue(faBudgetName."Budget Dimension 2 Code", Rec.GetFilter(Rec."Budget Dimension 2 Code"));

        if Rec.GetFilter(Rec."Budget Dimension 3 Code") <> '' then
            Rec."Budget Dimension 3 Code" :=
              GetFirstDimValue(faBudgetName."Budget Dimension 3 Code", Rec.GetFilter(Rec."Budget Dimension 3 Code"));

        if Rec.GetFilter(Rec."Location Code") <> '' then
            Rec."Location Code" := GetFirstLocationCode(Rec.GetFilter(Rec."Location Code"));
    end;

    trigger OnOpenPage()
    begin
        if Rec.GetFilter(Rec."Budget Name") = '' then
            faBudgetName.Init
        else begin
            //  COPYFILTER("Analysis Area",fabudgetName."Analysis Area");
            Rec.Copyfilter(Rec."Budget Name", faBudgetName.Name);
            faBudgetName.FindFirst;
        end;

        CurrPage.Editable := not faBudgetName.Blocked;
        GLSetup.Get;
        "Global Dimension 1 CodeEnable" := GLSetup."Global Dimension 1 Code" <> '';
        "Global Dimension 2 CodeEnable" := GLSetup."Global Dimension 2 Code" <> '';
        "Budget Dimension 1 CodeEnable" := faBudgetName."Budget Dimension 1 Code" <> '';
        "Budget Dimension 2 CodeEnable" := faBudgetName."Budget Dimension 2 Code" <> '';
        "Budget Dimension 3 CodeEnable" := faBudgetName."Budget Dimension 3 Code" <> '';
        "Global Dimension 1 CodeVisible" := GLSetup."Global Dimension 1 Code" <> '';
        "Global Dimension 2 CodeVisible" := GLSetup."Global Dimension 2 Code" <> '';
        "Budget Dimension 1 CodeVisible" := faBudgetName."Budget Dimension 1 Code" <> '';
        "Budget Dimension 2 CodeVisible" := faBudgetName."Budget Dimension 2 Code" <> '';
        "Budget Dimension 3 CodeVisible" := faBudgetName."Budget Dimension 3 Code" <> '';
    end;

    var
        GLSetup: Record "General Ledger Setup";
        faBudgetName: Record "G/L Budget Name";
        LowestModifiedEntryNo: Integer;
        [InDataSet]
        "Global Dimension 1 CodeVisible": Boolean;
        [InDataSet]
        "Global Dimension 2 CodeVisible": Boolean;
        [InDataSet]
        "Budget Dimension 1 CodeVisible": Boolean;
        [InDataSet]
        "Budget Dimension 2 CodeVisible": Boolean;
        [InDataSet]
        "Budget Dimension 3 CodeVisible": Boolean;
        [InDataSet]
        "Global Dimension 1 CodeEnable": Boolean;
        [InDataSet]
        "Global Dimension 2 CodeEnable": Boolean;
        [InDataSet]
        "Budget Dimension 1 CodeEnable": Boolean;
        [InDataSet]
        "Budget Dimension 2 CodeEnable": Boolean;
        [InDataSet]
        "Budget Dimension 3 CodeEnable": Boolean;
        BudgetaryControl: Record "Budgetary Control Setup";
        BudgetEntry: Record "G/L Budget Entry";

    local procedure GetFirstItem(faFilter: Text[250]): Code[20]
    var
        FA: Record "Fixed Asset";
    begin
        begin
            FA.SetFilter(FA."No.", faFilter);
            if FA.FindFirst then
                exit(FA."No.");

            exit('');
        end;
    end;

    local procedure GetFirstDate(DateFilter: Text[250]): Date
    var
        Period: Record Date;
    begin
        if DateFilter = '' then
            exit(0D);
        begin
            Period.SetRange(Period."Period Type", Period."period type"::Date);
            Period.SetFilter(Period."Period Start", DateFilter);
            if Period.FindFirst then
                exit(Period."Period Start");

            exit(0D);
        end;
    end;

    local procedure GetFirstDimValue(DimCode: Code[20]; DimValFilter: Text[250]): Code[20]
    var
        DimVal: Record "Dimension Value";
    begin
        if (DimCode = '') or (DimValFilter = '') then
            exit('');
        begin
            DimVal.SetRange(DimVal."Dimension Code", DimCode);
            DimVal.SetFilter(DimVal.Code, DimValFilter);
            if DimVal.FindFirst then
                exit(DimVal.Code);

            exit('');
        end;
    end;

    local procedure GetFirstLocationCode(LocationCodetFilter: Text[250]): Code[10]
    var
        Location: Record Location;
    begin
        begin
            Location.SetFilter(Location.Code, LocationCodetFilter);
            if Location.FindFirst then
                exit(Location.Code);

            exit('');
        end;
    end;
}

