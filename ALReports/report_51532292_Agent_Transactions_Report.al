#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532292 "Agent Transactions Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Agent Transactions Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Agent Transactions Two";"Agent Transactions Two")
        {
            RequestFilterFields = "Agent Code","Date Posted","Transaction Type";
            column(ReportForNavId_1; 1)
            {
            }
            column(Transaction_Date;"Agent Transactions Two"."Transaction Time")
            {
            }
            column(Agent_Code;"Agent Transactions Two"."Agent Code")
            {
            }
            column(Document_No;"Agent Transactions Two"."Document No.")
            {
            }
            column(Account_No;"Agent Transactions Two"."Account No.")
            {
            }
            column(Name;"Agent Transactions Two"."Account Name"+SavingsAccountName)
            {
            }
            column(Transaction_Type;"Agent Transactions Two"."Transaction Type")
            {
            }
            column(Description;"Agent Transactions Two".Description)
            {
            }
            column(Amount;"Agent Transactions Two".Amount)
            {
            }
            column(Company_Picture;CompanyInformation.Picture)
            {
            }
            column(Company_Name;CompanyInformation.Name)
            {
            }
            column("count";i)
            {
            }
            column(SavingsAccountName;SavingsAccountName)
            {
            }

            trigger OnAfterGetRecord()
            begin
                LN:= '';

                i += 1;
                SavingsAccountName := '';
                LoansMemberName := '';
                SavingsAccountName :=LoansMemberName;

                if SavingsAccounts.Get("Agent Transactions Two"."Account No.") then
                   SavingsAccountName := SavingsAccounts.Name;

                if "Agent Transactions Two"."Account No." = '' then begin
                  LN:= "Agent Transactions Two"."Loan No";
                  "Agent Transactions Two"."Account No.":= LN;
                  if  Loans.Get (LN)then begin
                  //LoansMemberName := Loans."Member Name";
                  //"Agent Transactions Two"."Account Name":= LoansMemberName;
                  "Agent Transactions Two"."Account Name":=Loans."Member Name";
                end else
                  "Agent Transactions Two"."Account No.":= "Agent Transactions Two"."Account No.";
                  end;
                  GLEntry.Reset;
                  GLEntry.SetRange("Document No.","Agent Transactions Two"."Document No.");
                  GLEntry.SetRange("Posting Date","Agent Transactions Two"."Transaction Date");
                  GLEntry.SetRange(Reversed,true);
                  if GLEntry.Find('-') then begin
                    CurrReport.Skip;
                    end;
            end;
        }
    }

    requestpage
    {

        layout
        {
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
        CompanyInformation.Get;
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
        i: Integer;
        SavingsAccounts: Record "Savings Accounts";
        SavingsAccountName: Text[100];
        LN: Code[20];
        Loans: Record Loans;
        LoansMemberName: Text[100];
        GLEntry: Record "G/L Entry";
}
