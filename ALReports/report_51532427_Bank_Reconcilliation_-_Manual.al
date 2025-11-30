#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532427 "Bank Reconcilliation - Manual"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Bank Reconcilliation - Manual.rdlc';

    dataset
    {
        dataitem("Bank Acc. Reconciliation Line";"Bank Acc. Reconciliation Line")
        {
            RequestFilterFields = "Bank Account No.","Statement Type","Statement No.";
            column(ReportForNavId_1000000000; 1000000000)
            {
            }
            column(CompInfo_Name;CompInfo.Name)
            {
            }
            column(CompInfo_Picture;CompInfo.Picture)
            {
            }
            column(CompInfoAddress;CompInfo.Address)
            {
            }
            column(CompInfoAddress2;CompInfo."Post Code")
            {
            }
            column(CompInfoCity;CompInfo.City)
            {
            }
            column(AppliedFilters;APPLIEDFILTERS)
            {
            }
            column(Bank_Name;Bank_Name)
            {
            }
            column(Bank_AC_No;Bank_AC_No)
            {
            }
            column(Bank_Code;Bank_Code)
            {
            }
            column(Reconciliation_As_At;Reconciliation_As_At)
            {
            }
            column(Bank_AC_Balance;Bank_AC_Balance)
            {
            }
            column(Tot_Unpresented_Cheques;Tot_Unpresented_Cheques)
            {
            }
            column(Tot_Uncredited_Cheques;Tot_Uncredited_Cheques)
            {
            }
            column(Reconcilled_Cash_Book_Balance;Reconcilled_Cash_Book_Balance)
            {
            }
            column(Balance_On_Bank_Statement;Balance_On_Bank_Statement)
            {
            }
            column(Difference_To_Be_Explained;Difference_To_Be_Explained)
            {
            }
            column(Tot_Differences;Tot_Differences)
            {
            }
            column(Recon_Status;Recon_Status)
            {
            }
            column(Document_No_BankRecLine;"Bank Acc. Reconciliation Line"."Document No.")
            {
            }
            column(Transaction_Date_BankRecLine;"Bank Acc. Reconciliation Line"."Transaction Date")
            {
            }
            column(Description_BankRecLine;"Bank Acc. Reconciliation Line".Description)
            {
            }
            column(Applied_Amount_BankRecLine;"Bank Acc. Reconciliation Line"."Applied Amount")
            {
            }
            column(Reconciled_BankRecLine;"Bank Acc. Reconciliation Line".Reconciled)
            {
            }
            column(Check_No_BankRecLine;"Bank Acc. Reconciliation Line"."Check No.")
            {
            }
            column(Difference_BankRecLine;"Bank Acc. Reconciliation Line".Difference)
            {
            }
            column(Type_BankAccReconciliationLine;"Bank Acc. Reconciliation Line".Type)
            {
            }
            column(StatementAmount_BankAccReconciliationLine;"Bank Acc. Reconciliation Line"."Statement Amount")
            {
            }
            column(ReconCashBookBalance;ReconCashBookBalance)
            {
            }
            column(TotalUnreconcillingItems;TotalUnreconcillingItems)
            {
            }

            trigger OnAfterGetRecord()
            begin


                if TotalUnreconcillingItems <> 0 then
                begin
                    Recon_Status:='Reconciliation is incomplete please go through it again';
                end else
                begin
                    Recon_Status:='';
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
    var
        Err_BankAccountNo: label 'Please specify bank Account No.';
    begin

        CompInfo.Reset;
        CompInfo.Get;
        CompInfo.CalcFields(Picture);

        //Get Applied Filters
        APPLIEDFILTERS:='Applied Filters: ' + "Bank Acc. Reconciliation Line".GetFilters;
        CURR_BANK_AC:=Format("Bank Acc. Reconciliation Line".GetFilter("Bank Acc. Reconciliation Line"."Bank Account No."));
        CURR_STATEMENT_NO:=Format("Bank Acc. Reconciliation Line".GetFilter("Bank Acc. Reconciliation Line"."Statement No."));


        //Bank A/C Recon Header
        BankAccRecon.Reset;
        BankAccRecon.SetRange(BankAccRecon."Bank Account No.",CURR_BANK_AC);
        BankAccRecon.SetRange("Statement No.",CURR_STATEMENT_NO);
        if BankAccRecon.Find('-') then
        begin
              //Testfields
              BankAccRecon.TestField("Statement Date");
              BankAccRecon.TestField("Statement Ending Balance");
              BankAccRecon.TestField("Statement No.");

              Reconciliation_As_At:=BankAccRecon."Statement Date";
              Balance_On_Bank_Statement:=BankAccRecon."Statement Ending Balance";

              //Bank Details
              BankAccount.Reset;
              BankAccount.SetRange("No.",BankAccRecon."Bank Account No.");
              BankAccount.SetRange("Date Filter",0D,BankAccRecon."Statement Date");
              if BankAccount.Find('-') then
              begin
                  Bank_AC_No:=BankAccount."Bank Account No.";
                  Bank_Code:=BankAccount."No." + ' - ' + UpperCase(BankAccount.Name) + ' - ' + Bank_AC_No;

                  //Cash Book Book Balance
                  BankAccount.CalcFields("Balance at Date");
                  Bank_AC_Balance:=BankAccount."Balance at Date";

                  //Statement Ending Balance
                  Stat_End_Bal:=BankAccRecon."Statement Ending Balance";
              end;
        end;

        //Initialize
        Clear(Tot_Unpresented_Cheques);
        Clear(Recon_Calc);
        Clear(Tot_Differences);
        Clear(Difference_To_Be_Explained);
        Clear(Tot_Uncredited_Cheques);

        //Total Differences
        ReconLine_Diffrences.Reset;
        ReconLine_Diffrences.SetCurrentkey("Statement Type","Bank Account No.","Statement No.","Statement Line No.");
        ReconLine_Diffrences.SetRange("Bank Account No.",CURR_BANK_AC);
        ReconLine_Diffrences.SetRange("Statement No.",CURR_STATEMENT_NO);
        //ReconLine_Diffrences.SETRANGE(Type,"Bank Acc. Reconciliation Line".Type::Difference);
        ReconLine_Diffrences.SetFilter(Difference,'<>%1',0);
        if ReconLine_Diffrences.Find('-') then
        begin
            ReconLine_Diffrences.CalcSums(Difference);
            Tot_Differences:=ReconLine_Diffrences.Difference;
        end;

        //Total Unpresented Cheques
        ReconLine_UnpresentedCheques.Reset;
        ReconLine_UnpresentedCheques.SetRange("Bank Account No.",CURR_BANK_AC);
        ReconLine_UnpresentedCheques.SetRange("Statement No.",CURR_STATEMENT_NO);
        ReconLine_UnpresentedCheques.SetRange(Reconciled,false);
        ReconLine_UnpresentedCheques.SetFilter("Applied Amount",'<%1',0);
        if ReconLine_UnpresentedCheques.Find('-') then
        begin
            repeat
                Tot_Unpresented_Cheques:=Tot_Unpresented_Cheques + ReconLine_UnpresentedCheques."Applied Amount";
            until ReconLine_UnpresentedCheques.Next =0;
        end;

        //Total Difference to be Explained
        ReconLine_Diffrences.Reset;
        ReconLine_Diffrences.SetRange("Bank Account No.",CURR_BANK_AC);
        ReconLine_Diffrences.SetRange("Statement No.",CURR_STATEMENT_NO);
        ReconLine_Diffrences.SetFilter(Difference,'<>%1',0);
        //ReconLine_Diffrences.SETRANGE(Type,ReconLine_Diffrences.Type::Difference);
        if ReconLine_Diffrences.Find('-') then
        begin
            repeat
                Difference_To_Be_Explained:=ReconLine_Diffrences."Statement Amount";
            until ReconLine_Diffrences.Next =0;
        end  else
        begin
            Difference_To_Be_Explained:=0;
        end;


        //Tot_Uncredited_Cheques
        ReconLine_Uncredited_Cheques.Reset;
        ReconLine_Uncredited_Cheques.SetRange("Bank Account No.",CURR_BANK_AC);
        ReconLine_Uncredited_Cheques.SetRange("Statement No.",CURR_STATEMENT_NO);
        ReconLine_Uncredited_Cheques.SetFilter("Applied Amount",'>%1',0);
        ReconLine_Uncredited_Cheques.SetRange(Reconciled,false);
        if ReconLine_Uncredited_Cheques.Find('-') then
        begin
            repeat
                Tot_Uncredited_Cheques += ReconLine_Uncredited_Cheques."Applied Amount";
            until ReconLine_Uncredited_Cheques.Next =0;
        end  else
        begin
            Tot_Uncredited_Cheques:=0;
        end;


        //Reconcilled cash book balance
        ReconCashBookBalance:=Bank_AC_Balance + Tot_Unpresented_Cheques - Tot_Uncredited_Cheques + Difference_To_Be_Explained;


        //Total Unreconcilling Items
        TotalUnreconcillingItems:=Tot_Unpresented_Cheques + Tot_Uncredited_Cheques;
    end;

    var
        CompInfo: Record "Company Information";
        BankAccount: Record "Bank Account";
        BankAccRecon: Record "Bank Acc. Reconciliation";
        ReconLine_Diffrences: Record "Bank Acc. Reconciliation Line";
        ReconLine_UnpresentedCheques: Record "Bank Acc. Reconciliation Line";
        Bank_Name: Text;
        Bank_AC_No: Text;
        Bank_Code: Text;
        Reconciliation_As_At: Date;
        Bank_AC_Balance: Decimal;
        Tot_Unpresented_Cheques: Decimal;
        Tot_Uncredited_Cheques: Decimal;
        Reconcilled_Cash_Book_Balance: Decimal;
        Balance_On_Bank_Statement: Decimal;
        Difference_To_Be_Explained: Decimal;
        Recon_Status: Text;
        Recon_Calc: Decimal;
        Stat_End_Bal: Decimal;
        Difference_Explained: Decimal;
        Tot_Differences: Decimal;
        CURR_BANK_AC: Text;
        CURR_STATEMENT_NO: Text;
        APPLIEDFILTERS: Text;
        ReconLine_Uncredited_Cheques: Record "Bank Acc. Reconciliation Line";
        ReconCashBookBalance: Decimal;
        TotalUnreconcillingItems: Decimal;


    procedure fn_Total_Unpresented()
    var
        BankRecUnPresented: Record "Bank Acc. Reconciliation Line";
    begin
    end;
}
