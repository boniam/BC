#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532001 "Trial1 Balance"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Trial Balance.rdlc';
    Caption = 'Trial Balance';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = sorting("No.") where(Bills = const(false));
            RequestFilterFields = "No.", "Account Type", "Date Filter", "Global Dimension 1 Filter", "Global Dimension 2 Filter";
            column(ReportForNavId_6710; 6710)
            {
            }
            column(namez; namez)
            {
            }
            column(STRSUBSTNO_Text000_PeriodText_; StrSubstNo(Text000, PeriodText))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(PeriodText; PeriodText)
            {
            }
            column(G_L_Account__TABLECAPTION__________GLFilter; "G/L Account".TableCaption + ': ' + GLFilter)
            {
            }
            column(GLFilter; GLFilter)
            {
            }
            column(G_L_Account_No_; "G/L Account"."No.")
            {
            }
            column(Trial_BalanceCaption; Trial_BalanceCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Net_ChangeCaption; Net_ChangeCaptionLbl)
            {
            }
            column(BalanceCaption; BalanceCaptionLbl)
            {
            }
            column(G_L_Account___No__Caption; "G/L Account".FieldCaption("G/L Account"."No."))
            {
            }
            column(PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaption; PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl)
            {
            }
            column(G_L_Account___Net_Change_Caption; G_L_Account___Net_Change_CaptionLbl)
            {
            }
            column(G_L_Account___Net_Change__Control22Caption; G_L_Account___Net_Change__Control22CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date_Caption; G_L_Account___Balance_at_Date_CaptionLbl)
            {
            }
            column(G_L_Account___Balance_at_Date__Control24Caption; G_L_Account___Balance_at_Date__Control24CaptionLbl)
            {
            }
            column(PageGroupNo; PageGroupNo)
            {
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
                column(G_L_Account___Net_Change_; "G/L Account"."Net Change")
                {
                }
                column(dormantsavings; netchangedo)
                {
                }
                column(activesavingsaccounts; netchange)
                {
                }
                column(G_L_Account___Net_Change__Control22; -"G/L Account"."Net Change")
                {
                    AutoFormatType = 1;
                }
                column(G_L_Account___Balance_at_Date_; "G/L Account"."Balance at Date")
                {
                }
                column(G_L_Account___Balance_at_Date__Control24; -"G/L Account"."Balance at Date")
                {
                    AutoFormatType = 1;
                }
                column(G_L_Account___Account_Type_; Format("G/L Account"."Account Type", 0, 2))
                {
                }
                column(No__of_Blank_Lines; "G/L Account"."No. of Blank Lines")
                {
                }
                column(SumGLAccDebit; SumGLAccDebit)
                {
                }
                column(SumGLAccCredit; SumGLAccCredit)
                {
                }
                dataitem(BlankLineRepeater; "Integer")
                {
                    column(ReportForNavId_7; 7)
                    {
                    }
                    column(BlankLineNo; BlankLineNo)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        //netchange:=-"G/L Account"."Net Change";

                        if "G/L Account"."No." <> '500-100-302' then begin
                            netchange := 0;
                            netchangedo := 0;
                        end;
                        if BlankLineNo = 0 then
                            CurrReport.Break;

                        BlankLineNo -= 1;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    BlankLineNo := "G/L Account"."No. of Blank Lines" + 1;
                    if "G/L Account"."No." <> '500-100-302' then begin
                        netchange := 0;
                        netchangedo := 0;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                //500-100-302
                netchange := 0;
                netchangedo := 0;
                UserSetup.Reset;
                UserSetup.SetRange("User Name", UserId);
                if UserSetup.Find('-') then begin
                    namez := UserSetup."Full Name";
                end;
                "G/L Account".CalcFields("G/L Account"."Net Change", "G/L Account"."Balance at Date", "G/L Account"."Debit Amount", "G/L Account"."Credit Amount");
                GLAccDebit := 0;
                GLAccCredit := 0;
                if "G/L Account"."Account Type" = "G/L Account"."account type"::Posting then begin
                    GLAccDebit := "G/L Account"."Debit Amount";
                    GLAccCredit := "G/L Account"."Credit Amount";
                end;
                SumGLAccDebit += GLAccDebit;
                SumGLAccCredit += GLAccCredit;

                if ChangeGroupNo then begin
                    PageGroupNo += 1;
                    ChangeGroupNo := false;
                end;

                ChangeGroupNo := "G/L Account"."New Page";
                //netchange:="G/L Account"."Net Change";
                //active savings
                //IF ActiveAccounts=TRUE THEN BEGIN
                if "G/L Account"."No." = '500-100-302' then begin
                    netchange := 0;
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetFilter(Status, '%1', SavingsAccounts.Status::Active);
                    SavingsAccounts.SetFilter("Date Filter", '..%1', Asat);
                    SavingsAccounts.SetFilter("Product Type", '%1|%2|%3|%4|%5|%6|%7', 'BAK', 'GP', 'JD', 'LENGO', 'SAVINGS', 'AGENCY', 'MKS');
                    if SavingsAccounts.Find('-') then begin
                        repeat
                            SavingsAccounts.CalcFields("Balance (LCY)");
                            netchange += SavingsAccounts."Balance (LCY)";
                        until SavingsAccounts.Next = 0;
                    end;
                end;
                //END;
                //  ERROR('date%1',"G/L Account");
                //dormant savings
                //     IF ActiveAccounts=TRUE THEN BEGIN
                if "G/L Account"."No." = '500-100-302' then begin
                    netchangedo := 0;
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetFilter(Status, '<>%1', SavingsAccounts.Status::Active);
                    SavingsAccounts.SetFilter("Date Filter", '..%1', Asat);
                    SavingsAccounts.SetFilter("Product Type", '%1|%2|%3|%4|%5|%6|%7', 'BAK', 'GP', 'JD', 'LENGO', 'SAVINGS', 'AGENCY', 'MKS');
                    if SavingsAccounts.Find('-') then begin
                        repeat
                            SavingsAccounts.CalcFields("Balance (LCY)");
                            netchangedo += SavingsAccounts."Balance (LCY)";
                        until SavingsAccounts.Next = 0;
                    end;
                end;//BAK|GP|JD|LENGO|SAVINGS|AGENCY|MKS
                    //    END;
                if "G/L Account"."No." <> '500-100-302' then begin
                    netchange := 0;
                    netchangedo := 0;
                end;
            end;

            trigger OnPreDataItem()
            begin
                PageGroupNo := 0;
                ChangeGroupNo := false;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Control2)
                {
                    field("Active Savings"; ActiveAccounts)
                    {
                        ApplicationArea = All;
                    }
                    field("As At"; Asat)
                    {
                        ApplicationArea = All;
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
        PeriodText := "G/L Account".GetFilter("Date Filter");
        netchange := 0;
    end;

    var
        Text000: label 'Period: %1';
        GLFilter: Text;
        PeriodText: Text[30];
        Trial_BalanceCaptionLbl: label 'Trial Balance';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        Net_ChangeCaptionLbl: label 'Net Change';
        BalanceCaptionLbl: label 'Balance';
        PADSTR_____G_L_Account__Indentation___2___G_L_Account__NameCaptionLbl: label 'Name';
        G_L_Account___Net_Change_CaptionLbl: label 'Debit';
        G_L_Account___Net_Change__Control22CaptionLbl: label 'Credit';
        G_L_Account___Balance_at_Date_CaptionLbl: label 'Debit';
        G_L_Account___Balance_at_Date__Control24CaptionLbl: label 'Credit';
        PageGroupNo: Integer;
        ChangeGroupNo: Boolean;
        BlankLineNo: Integer;
        GLAcc: Record "G/L Account";
        GLAccDebit: Decimal;
        GLAccCredit: Decimal;
        SumGLAccDebit: Decimal;
        SumGLAccCredit: Decimal;
        UserSetup: Record User;
        namez: Text[100];
        ActiveAccounts: Boolean;
        SavingsAccounts: Record "Savings Accounts";
        netchange: Decimal;
        netchangedo: Decimal;
        Asat: Date;
}
