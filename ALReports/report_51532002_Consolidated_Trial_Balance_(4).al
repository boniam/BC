#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532002 "Consolidate Trial Balance (4)"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Consolidated Trial Balance (4).rdlc';
    Caption = 'Consolidated Trial Balance (4)';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Business Unit"; "Business Unit")
        {
            DataItemTableView = sorting(Code) where(Consolidate = const(true));
            column(ReportForNavId_9370; 9370)
            {
            }

            trigger OnAfterGetRecord()
            begin
                j := j + 1;
                if j > ArrayLen(BusUnitColumn) then
                    Error(Text002, ArrayLen(BusUnitColumn));
                BusUnitColumn[j] := "Business Unit";
            end;

            trigger OnPreDataItem()
            begin
                PageGroupNo := 1;
                NextPageGroupNo := 1;

                j := 0;

                if BUFilter <> '' then
                    "Business Unit".SetFilter("Business Unit".Code, BUFilter);
            end;
        }
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Global Dimension 1 Filter", "Global Dimension 2 Filter", "Business Unit Filter";
            column(ReportForNavId_6710; 6710)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(STRSUBSTNO_Text003_PeriodText_; StrSubstNo(Text003, PeriodText))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(USERID; UserId)
            {
            }
            column(InThousands; InThousands)
            {
            }
            column(G_L_Account__TABLECAPTION__________GLFilter; "G/L Account".TableCaption + ': ' + GLFilter)
            {
            }
            column(GLFilter; GLFilter)
            {
            }
            column(AmountType; AmountType)
            {
                OptionCaption = 'Net Change,Balance';
            }
            column(EmptyString; '')
            {
            }
            column(BusUnitColumn_1__Code; BusUnitColumn[1].Code)
            {
            }
            column(BusUnitColumn_2__Code; BusUnitColumn[2].Code)
            {
            }
            column(BusUnitColumn_3__Code; BusUnitColumn[3].Code)
            {
            }
            column(BusUnitColumn_4__Code; BusUnitColumn[4].Code)
            {
            }
            column(ConsolidStartDate; ConsolidStartDate)
            {
            }
            column(ConsolidEndDate; ConsolidEndDate)
            {
            }
            column(NextPageGroupNo; NextPageGroupNo)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(NewPage; "G/L Account"."New Page")
            {
            }
            column(AccountType; Format("G/L Account"."Account Type", 0, 2))
            {
            }
            column(NoBlankLines; "G/L Account"."No. of Blank Lines")
            {
            }
            column(G_L_Account_No_; "G/L Account"."No.")
            {
            }
            column(Consolidated_Trial_Balance__4_Caption; Consolidated_Trial_Balance__4_CaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Amounts_are_in_whole_1000sCaption; Amounts_are_in_whole_1000sCaptionLbl)
            {
            }
            column(G_L_Account___No__Caption; "G/L Account".FieldCaption("G/L Account"."No."))
            {
            }
            column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaption; PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl)
            {
            }
            column(Amount_1__Amount_2__Amount_3__Amount_4_Caption; Amount_1__Amount_2__Amount_3__Amount_4_CaptionLbl)
            {
            }
            column(EliminationAmountCaption; EliminationAmountCaptionLbl)
            {
            }
            column(Amount_1__Amount_2__Amount_3__Amount_4__EliminationAmountCaption; Amount_1__Amount_2__Amount_3__Amount_4__EliminationAmountCaptionLbl)
            {
            }
            dataitem(BlankLineCounter; "Integer")
            {
                DataItemTableView = sorting(Number);
                column(ReportForNavId_8412; 8412)
                {
                }

                trigger OnPreDataItem()
                begin
                    BlankLineCounter.SetRange(BlankLineCounter.Number, 1, "G/L Account"."No. of Blank Lines");
                end;
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(ReportForNavId_5444; 5444)
                {
                }
                column(G_L_Account___No__; "G/L Account"."No.")
                {
                }
                column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__Name; PadStr('', "G/L Account".Indentation * 2) + "G/L Account".Name)
                {
                }
                column(Amount_1_; Amount[1])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_2_; Amount[2])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_3_; Amount[3])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_4_; Amount[4])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_1__Amount_2__Amount_3__Amount_4_; Amount[1] + Amount[2] + Amount[3] + Amount[4])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(EliminationAmount; EliminationAmount)
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_1__Amount_2__Amount_3__Amount_4__EliminationAmount; Amount[1] + Amount[2] + Amount[3] + Amount[4] + EliminationAmount)
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(G_L_Account___No___Control30; "G/L Account"."No.")
                {
                }
                column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__Name_Control31; PadStr('', "G/L Account".Indentation * 2) + "G/L Account".Name)
                {
                }
                column(Amount_1__Control32; Amount[1])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_2__Control33; Amount[2])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_3__Control34; Amount[3])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_4__Control35; Amount[4])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_1__Amount_2__Amount_3__Amount_4__Control36; Amount[1] + Amount[2] + Amount[3] + Amount[4])
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(EliminationAmount_Control37; EliminationAmount)
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Amount_1__Amount_2__Amount_3__Amount_4__EliminationAmount_Control38; Amount[1] + Amount[2] + Amount[3] + Amount[4] + EliminationAmount)
                {
                    AutoFormatType = 1;
                    DecimalPlaces = 0 : 0;
                }
                column(Integer_Number; Integer.Number)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                PageGroupNo := NextPageGroupNo;
                if "G/L Account"."New Page" then
                    NextPageGroupNo := PageGroupNo + 1;

                for i := j downto 1 do begin
                    "G/L Account".SetRange("G/L Account"."Business Unit Filter", BusUnitColumn[i].Code);
                    if (BusUnitColumn[i]."Starting Date" <> 0D) or (BusUnitColumn[i]."Ending Date" <> 0D) then
                        "G/L Account".SetRange("G/L Account"."Date Filter", BusUnitColumn[i]."Starting Date", BusUnitColumn[i]."Ending Date")
                    else
                        "G/L Account".SetRange("G/L Account"."Date Filter", ConsolidStartDate, ConsolidEndDate);

                    if AmountType = Amounttype::"Net Change" then begin
                        "G/L Account".CalcFields("G/L Account"."Net Change");
                        Amount[i] := "G/L Account"."Net Change";
                    end else begin
                        "G/L Account".CalcFields("G/L Account"."Balance at Date");
                        Amount[i] := "G/L Account"."Balance at Date";
                    end;
                    if InThousands then
                        Amount[i] := Amount[i] / 1000;
                end;
                "G/L Account".SetRange("G/L Account"."Date Filter", ConsolidStartDate, ConsolidEndDate);
                "G/L Account".SetRange("G/L Account"."Business Unit Filter", '');

                if AmountType = Amounttype::"Net Change" then begin
                    "G/L Account".CalcFields("G/L Account"."Net Change");
                    EliminationAmount := "G/L Account"."Net Change";
                end else begin
                    "G/L Account".CalcFields("G/L Account"."Balance at Date");
                    EliminationAmount := "G/L Account"."Balance at Date";
                end;
                if InThousands then
                    EliminationAmount := EliminationAmount / 1000;
            end;

            trigger OnPreDataItem()
            begin
                PageGroupNo := 1;
                NextPageGroupNo := 1;

                if j = 0 then
                    CurrReport.Break;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    group("Consolidation Period")
                    {
                        Caption = 'Consolidation Period';
                        field(ConsolidStartDate; ConsolidStartDate)
                        {
                            ApplicationArea = All;
                            Caption = 'Starting Date';
                            ClosingDates = true;
                        }
                        field(ConsolidEndDate; ConsolidEndDate)
                        {
                            ApplicationArea = All;
                            Caption = 'Ending Date';
                            ClosingDates = true;
                        }
                    }
                    field(AmountType; AmountType)
                    {
                        ApplicationArea = All;
                        Caption = 'Show';
                        OptionCaption = 'Net Change,Balance';
                    }
                    field(InThousands; InThousands)
                    {
                        ApplicationArea = All;
                        Caption = 'Amounts in whole 1000s';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        GLFilter := "G/L Account".GetFilters;
        if ConsolidStartDate = 0D then
            Error(Text000);
        if ConsolidEndDate = 0D then
            Error(Text001);
        "G/L Account".SetRange("Date Filter", ConsolidStartDate, ConsolidEndDate);
        PeriodText := "G/L Account".GetFilter("Date Filter");

        BUFilter := "G/L Account".GetFilter("Business Unit Filter");
    end;

    var
        Text000: label 'Enter the starting date for the consolidation period.';
        Text001: label 'Enter the ending date for the consolidation period.';
        Text002: label 'A maximum of %1 consolidating companies can be included in this report.';
        Text003: label 'Period: %1';
        ConsolidStartDate: Date;
        ConsolidEndDate: Date;
        InThousands: Boolean;
        AmountType: Option "Net Change",Balance;
        GLFilter: Text;
        EliminationAmount: Decimal;
        PeriodText: Text[30];
        BusUnitColumn: array[4] of Record "Business Unit";
        Amount: array[4] of Decimal;
        i: Integer;
        j: Integer;
        BUFilter: Text[250];
        PageGroupNo: Integer;
        NextPageGroupNo: Integer;
        Consolidated_Trial_Balance__4_CaptionLbl: label 'Consolidated Trial Balance (4)';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        Amounts_are_in_whole_1000sCaptionLbl: label 'Amounts are in whole 1000s.';
        PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl: label 'Name';
        Amount_1__Amount_2__Amount_3__Amount_4_CaptionLbl: label 'Total';
        EliminationAmountCaptionLbl: label 'Eliminations';
        Amount_1__Amount_2__Amount_3__Amount_4__EliminationAmountCaptionLbl: label 'Total Incl. Eliminations';
}
