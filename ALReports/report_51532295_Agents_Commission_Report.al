#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532295 "Agents Commission Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Agents Commission Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Agent Applications Two"; "Agent Applications Two")
        {
            DataItemTableView = sorting("Agent Code") order(ascending);
            RequestFilterFields = "Agent Code", Status, "Date Entered";
            column(ReportForNavId_1; 1)
            {
            }
            column(Agent_Code; "Agent Applications Two"."Agent Code")
            {
            }
            column(Name; "Agent Applications Two".Name)
            {
            }
            column(Comm_Account; "Agent Applications Two"."Comm Account")
            {
            }
            column(Mobile_Number; "Agent Applications Two"."Mobile No")
            {
            }
            column(Place_of_Business; "Agent Applications Two"."Place of Business")
            {
            }
            column(Date_of_Approval; "Agent Applications Two"."Date Entered")
            {
            }
            column(Balance; Codeunit::MobileBanking)
            {
            }
            column(AgentCommissionBalance; AgentCommissionBalance)
            {
            }
            column(CI_Picture; CompanyInformation.Picture)
            {
            }
            column(CI_Name; CompanyInformation.Name)
            {
            }
            column(DateRange; DateRange)
            {
            }
            column(Agents_Commission; AgComms)
            {
            }

            trigger OnAfterGetRecord()
            var
                GLAccount: Record "G/L Account";
                GeneralSetUp: Record "General Set-Up";
                GLEntry: Record "G/L Entry";
            begin


                AgentCommissionBalance := 0;
                if not "Agent Applications Two"."Internal Agent" then begin
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange("No.", "Agent Applications Two"."Comm Account");
                    if SavingsAccounts.FindFirst then begin
                        SavingsAccounts.CalcFields(Balance);
                        AgentCommissionBalance := SavingsAccounts.Balance;
                    end;
                end else begin
                    GeneralSetUp.Get;
                    GeneralSetUp.TestField("Sacco Comm G/L");

                    if GetDocumentNumberFilter <> '' then begin
                        GLEntry.Reset;
                        GLEntry.SetRange("G/L Account No.", GeneralSetUp."Sacco Comm G/L");
                        GLEntry.SetRange("Posting Date", StartDate, EndDate);
                        GLEntry.SetFilter("Document No.", GetDocumentNumberFilter);
                        if GLEntry.FindFirst then begin
                            GLEntry.CalcSums(Amount);
                            AgentCommissionBalance := Abs(GLEntry.Amount);
                        end;
                    end;

                end;


                AgentCommLog.Reset;
                AgentCommLog.SetRange("Date Logged", StartDate, EndDate);
                AgentCommLog.SetFilter("Document No", GetDocumentNumberFilter);
                if AgentCommLog.Find('-') then begin
                    AgentCommLog.CalcSums("Agent Comission");
                    AgComms := AgentCommLog."Agent Comission";
                end;
            end;

            trigger OnPreDataItem()
            var
                ErrValue: label 'Both start date and end date must have a value';
            begin
                if (StartDate = 0D) or (EndDate = 0D) then
                    Error(ErrValue);
                DateRange := Format(StartDate) + '..' + Format(EndDate);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Date Range")
                {
                    field("Start Date"; StartDate)
                    {
                        ApplicationArea = All;
                    }
                    field("End Date"; EndDate)
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            StartDate := CalcDate('-1M', Today);
            EndDate := Today;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInformation.Get;
        CompanyInformation.CalcFields(CompanyInformation.Picture);
    end;

    var
        SavingsAccounts: Record "Savings Accounts";
        AgentCommissionBalance: Decimal;
        CompanyInformation: Record "Company Information";
        StartDate: Date;
        EndDate: Date;
        DateRange: Text;
        AgentCommLog: Record "Agent Transactions Charged";
        AgenntTrans: Record "Agent Transactions Two";
        AgComms: Decimal;

    local procedure GetDocumentNumberFilter(): Text
    var
        AgentTransactions: Record "Agent Transactions Two";
        DocNos: Text;
        TotalCount: Integer;
        iterator: Integer;
    begin
        DocNos := '';
        AgentTransactions.Reset;
        AgentTransactions.SetRange("Transaction Date", StartDate, EndDate);
        AgentTransactions.SetRange(Posted, true);
        AgentTransactions.SetRange("Agent Code", "Agent Applications Two"."Agent Code");
        if AgentTransactions.FindFirst then begin
            TotalCount := AgentTransactions.Count;
            repeat
                iterator += 1;
                if TotalCount <> iterator then
                    DocNos += AgentTransactions."Document No." + '|'
                else
                    DocNos += AgentTransactions."Document No."
              until AgentTransactions.Next = 0;
        end;
        exit(DocNos);
    end;
}
