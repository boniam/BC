#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532059 "Generate Monthly rent"
{
    ProcessingOnly = true;
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Customer; Customer)
        {
            column(ReportForNavId_4645; 4645)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //MESSAGE('HELLO');{
                //days:=TODAY-Loans."Disbursement Date";
                //IF (days=31) OR (days=61) THEN BEGIN
                /*LoansInterest.RESET;
              LoansInterest.SETRANGE(No,"Document No.");
              IF LoansInterest.FIND('-') THEN LoansInterest.DELETEALL;*/
                GeneralSetUp.Get();
                Customer1.Reset;
                Customer1.SetRange("No.", Customer."No.");
                //Customer1.SETFILTER(Status,'<>%1',Members.Status::Deceased);
                if Customer1.Find('-') then begin
                    repeat
                        CurrDate := Today;
                        Customer1.CalcFields(Customer1."Balance (LCY)");//"Current Loans Category-SASRA");
                        CurrMonth := CalcDate('+CM', CurrDate);
                        FirstMonthDate := CalcDate('CM', CurrDate);
                        FirstDate := CalcDate('-CM', CurrDate);
                        MidDate := CalcDate('15D', FirstDate);
                        EndDate := CalcDate('+1M', CurrMonth);
                        LastMonthDate := CalcDate('CM', FirstMonthDate);
                        FirstDay := CalcDate('-2M', LastMonthDate);
                        //MESSAGE('HELLE %1',LastMonthDate);
                        Principle := 0;
                        IntCharged := 0;
                        MonthDays := 0;
                        TotalMRepay := 0;

                        //MESSAGE('TEST %1',CurrMonth);
                        //LoanAmount:="Approved Amount";
                        //CALCFIELDS("Outstanding Balance");
                        LoanAmount := Customer1."Monthly Rent";

                        LoansInterest.Init;
                        LoansInterest.No := "Document No.";
                        LoansInterest."Loan No." := Customer1."No.";
                        LoansInterest.TestField(LoansInterest."Loan No.");
                        LoansInterest."Account Type" := LoansInterest."account type"::Customer;
                        LoansInterest."Account No" := Customer1."No.";
                        LoansInterest.TestField(LoansInterest."Account No");
                        LoansInterest."Interest Date" := LastMonthDate;//RecBuffer."Posting Date";//TODAY;
                        LoansInterest."Issued Date" := Customer1."Last Date Modified";

                        LoansInterest.Description := 'Rent Due' + Format(LastMonthDate);//RecBuffer.Description;
                        LoansInterest."Interest Amount" := LoanAmount;

                        Customer1.CalcFields(Customer1."Balance (LCY)");
                        LoansInterest."Outstanding Balance" := Customer1."Balance (LCY)";
                        LoansInterest."Outstanding Interest" := Customer1.GetSalesLCY;
                        //LoansInterest."Loan Product type":=Loans."Loan Product Type";
                        //LoansInterest."Repayment Bill":=Principle;
                        LoansInterest."Bal. Account Type" := LoansInterest."bal. account type"::"G/L Account";
                        LoansInterest."Bal. Account No." := '600-000-402';//LoanType."Suspend Interest Account [G/L]";


                        LoansInterest.TestField(LoansInterest."Bal. Account No.");
                        if CustMember.Get(Loans."Loan Account") then begin
                            LoansInterest.Status := Customer1.Status;
                            LoansInterest.Blocked := Customer1.Blocked;
                            if LoansInterest."Repayment Bill" < 0 then
                                LoansInterest."Repayment Bill" := 0;
                        end;
                        LoansInterest.Insert;

                    //
                    until Customer1.Next = 0;
                end;
                //END;

            end;

            trigger OnPostDataItem()
            begin
                Message('Process Completed Successfully');
            end;

            trigger OnPreDataItem()
            begin
                if "Document No." = '' then
                    "Document No." := 'RENT DUE' + Format(Today);//ERROR('Document No. Must have a Value')
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(PDate; PDate)
                {
                    ApplicationArea = All;
                    Caption = 'Posting Date';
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
        RecBuffLines.Reset;
        //RecBuffLines.SETRANGE(RecBuffLines.No,"Document No.");
        if RecBuffLines.Find('-') then
            RecBuffLines.DeleteAll;
    end;

    var
        PeriodicActivities: Codeunit "Periodic Activities";
        LoanType: Record "Product Factory";
        Gnljnline: Record "Gen. Journal Line";
        LineNo: Integer;
        DocNo: Code[20];
        PDate: Date;
        LoansCaptionLbl: label 'Loans';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        VarienceCaptionLbl: label 'Varience';
        "Document No.": Code[20];
        LoanAmount: Decimal;
        CustMember: Record Members;
        Text001: label 'Document No. Must be equal to No.';
        CurrDate: Date;
        FirstMonthDate: Date;
        CurrMonth: Date;
        MidDate: Date;
        EndDate: Date;
        LastMonthDate: Date;
        FirstDay: Date;
        FirstDate: Date;
        LoansInterest: Record "Loans Interest";
        IntCharged: Decimal;
        Principle: Decimal;
        SuspendedInterestAccounts: Record "Suspended Interest Accounts";
        MonthDays: Integer;
        Members: Record Members;
        GeneralSetUp: Record "General Set-Up";
        Memb: Record Members;
        TotalMRepay: Decimal;
        InterestBuffer: Record "Interest Buffer";
        RecBuffLines: Record "Interest Buffer";
        days: Integer;
        Loans: Record Loans;
        Customer1: Record Customer;
}
