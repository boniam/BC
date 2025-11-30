#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532306 "SASRA Deposit Return Form 3"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/SASRA Deposit Return Form 3.rdlc';

    dataset
    {
        dataitem(Customer;"Savings Accounts")
        {
            DataItemTableView = sorting("No.") where("Balance (LCY)"=filter(<>0));
            RequestFilterFields = "Date Filter";
            column(ReportForNavId_1102755000; 1102755000)
            {
            }
            column(CompanyName;CompanyInfo1.Name)
            {
            }
            column(Count1;COUNT1)
            {
            }
            column(Count2;COUNT2)
            {
            }
            column(Count3;COUNT3)
            {
            }
            column(Count4;COUNT4)
            {
            }
            column(Count5;COUNT5)
            {
            }
            column(Account1;ACOUNT1)
            {
            }
            column(Account2;ACOUNT2)
            {
            }
            column(Account3;ACOUNT3)
            {
            }
            column(Account4;ACOUNT4)
            {
            }
            column(Account5;ACOUNT5)
            {
            }
            column(Faccount1;FACOUNT1)
            {
            }
            column(Faccount2;FACOUNT2)
            {
            }
            column(Faccount3;FACOUNT3)
            {
            }
            column(Faccount4;FACOUNT4)
            {
            }
            column(Faccount5;FACOUNT5)
            {
            }
            column(Bal1;BAL1)
            {
            }
            column(Bal2;BAL2)
            {
            }
            column(Bal3;BAL3)
            {
            }
            column(Bal4;BAL4)
            {
            }
            column(Bal5;BAL5)
            {
            }
            column(Abal1;ABAL1)
            {
            }
            column(Abal2;ABAL2)
            {
            }
            column(Abal3;ABAL3)
            {
            }
            column(Abal4;ABAL4)
            {
            }
            column(Abal5;ABAL5)
            {
            }
            column(Fbal1;FABAL1)
            {
            }
            column(Fbal2;FABAL2)
            {
            }
            column(Fbal3;FABAL3)
            {
            }
            column(Fbal4;FABAL4)
            {
            }
            column(Fbal5;FABAL5)
            {
            }
            column(ACOUNT;ACOUNT)
            {
            }
            column(ABAL;ABAL)
            {
            }
            column(TotalCount;TotalCount)
            {
            }
            column(TotalBal;TotalBal)
            {
            }

            trigger OnAfterGetRecord()
            begin
                
                CompanyInfo1.Get;
                CompanyInfo1.CalcFields(CompanyInfo1.Picture);
                Shares:=0;
                Customer.Balance:=0;
                Fbalance:=0;
                
                
                dates :=Customer.GetRangemax(Customer."Date Filter");
                Evaluate(FromDateS,Format(dates));
                
                
                
                DateFilter:='..'+FromDateS;
                
                SavingsAccounts.Reset;
                SavingsAccounts.SetCurrentkey(SavingsAccounts."No.");
                SavingsAccounts.SetRange(SavingsAccounts."Product Category",SavingsAccounts."product category"::"Deposit Contribution");
                SavingsAccounts.SetFilter(SavingsAccounts."Date Filter",DateFilter);
                if cust.Find('-') then begin
                repeat
                //error
                SavingsAccounts.CalcFields(SavingsAccounts.Balance);
                Shares:=(SavingsAccounts.Balance);
                if  (Shares<=50000) then begin
                BAL1:=BAL1+ Shares;
                COUNT1:=COUNT1+1;
                end else if (Shares>50000) and (Shares<=100000) then begin
                BAL2:=BAL2+ Shares;
                COUNT2:=COUNT2+1;
                end else if (Shares>100000) and (Shares<=300000) then begin
                BAL3:=BAL3+ Shares;
                COUNT3:=COUNT3+1;
                end else if (Shares>300000) and (Shares<=1000000) then begin
                BAL4:=BAL4+ Shares;
                COUNT4:=COUNT4+1;
                end else if Shares>1000000 then begin
                BAL5:=BAL5+ Shares;
                COUNT5:=COUNT5+1;
                end;
                until SavingsAccounts.Next=0;
                end;
                
                /*
                //Shares:=0;
                cust.RESET;
                cust.SETCURRENTKEY(cust."Customer Posting Group");
                cust.SETRANGE(cust."Customer Posting Group",'MICRO');
                cust.SETFILTER(cust."Date Filter",DateFilter);
                IF cust.FIND('-') THEN BEGIN
                REPEAT
                cust.CALCFIELDS(cust."Current Shares");
                
                Shares:=(cust."Current Shares");
                IF  (Shares<=50000) THEN BEGIN
                BAL1:=BAL1+ Shares;
                COUNT1:=COUNT1+1;
                END ELSE IF (Shares>50000) AND (Shares<=100000) THEN BEGIN
                BAL2:=BAL2+ Shares;
                COUNT2:=COUNT2+1;
                END ELSE IF (Shares>100000) AND (Shares<=300000) THEN BEGIN
                BAL3:=BAL3+ Shares;
                COUNT3:=COUNT3+1;
                END ELSE IF (Shares>300000) AND (Shares<=1000000) THEN BEGIN
                BAL4:=BAL4+ Shares;
                COUNT4:=COUNT4+1;
                END ELSE IF Shares>1000000 THEN BEGIN
                BAL5:=BAL5+ Shares;
                COUNT5:=COUNT5+1;
                END;
                UNTIL cust.NEXT=0;
                END;
                */
                
                Account.Reset;
                Account.SetRange(Account."Product Category",Account."product category"::" ");
                //Account.SETRANGE(Account."Loan Disbursement Account",TRUE);
                Account.SetFilter(Account."Date Filter",DateFilter);
                if Account.Find('-') then begin
                repeat
                Account.CalcFields(Account."Balance (LCY)");
                Customer.Balance:=Account."Balance (LCY)";
                if (Customer.Balance <= 50000) then begin
                ABAL1:=ABAL1+ Customer.Balance;
                ACOUNT1:=ACOUNT1+1;
                end else if (Customer.Balance>50000) and (Customer.Balance<=100000) then begin
                ABAL2:=ABAL2+ Customer.Balance;
                ACOUNT2:=ACOUNT2+1;
                end else if (Customer.Balance>100000) and (Customer.Balance<=300000) then begin
                ABAL3:=ABAL3+ Customer.Balance;
                ACOUNT3:=ACOUNT3+1;
                end else if (Customer.Balance>300000) and (Customer.Balance<=1000000) then begin
                ABAL4:=ABAL4+ Customer.Balance;
                ACOUNT4:=ACOUNT4+1;
                end else if Customer.Balance > 1000000 then begin
                ABAL5:=ABAL5+ Customer.Balance;
                ACOUNT5:=ACOUNT5+1;
                end;
                until Account.Next=0;
                end;
                
                
                Account.Reset;
                Account.SetRange(Account."Product Category",Account."product category"::"Fixed Deposit");
                Account.SetFilter(Account."Date Filter",DateFilter);
                if Account.Find('-') then begin
                repeat
                Account.CalcFields(Account."Balance (LCY)");
                Fbalance:=Account."Balance (LCY)";
                
                if Fbalance<=50000 then begin
                FABAL1:=FABAL1+ Fbalance;
                FACOUNT1:=FACOUNT1+1;
                end else if (Fbalance>50000) and (Fbalance<=100000) then begin
                FABAL2:=FABAL2+ Fbalance;
                FACOUNT2:=FACOUNT2+1;
                end else if (Fbalance>100000) and (Fbalance<=300000) then begin
                FABAL3:=FABAL3+ Fbalance;
                FACOUNT3:=FACOUNT3+1;
                end else if (Fbalance>300000) and (Fbalance<=1000000) then begin
                FABAL4:=FABAL4+ Fbalance;
                FACOUNT4:=FACOUNT4+1;
                end else if Fbalance>1000000 then begin
                FABAL5:=FABAL5+ Fbalance;
                FACOUNT5:=FACOUNT5+1;
                end;
                until Account.Next=0;
                
                end;
                
                TotalBal:=BAL1+BAL2+BAL3+BAL4+BAL5+ABAL1+ABAL2+ABAL3+ABAL4+ABAL5+FABAL1+FABAL2+FABAL3+FABAL4+FABAL5;
                TotalCount:=COUNT1+COUNT2+COUNT3+COUNT4+COUNT5+ACOUNT1+ACOUNT2+ACOUNT3+ACOUNT4+ACOUNT5
                +FACOUNT1+FACOUNT2+FACOUNT3+FACOUNT4+FACOUNT5;
                /*
                IF ASAT=0D THEN
                ASAT:=TODAY;
                
                DFilter:='01/01/14..'+FORMAT(ASAT);
                
                //SavingsAccounts.SETFILTER(SavingsAccounts."Date Filter",DFilter);
                
                
                //Take care of shares
                SavingsAccounts.SETCURRENTKEY("No.");
                SavingsAccounts.SETRANGE("No.","Savings Accounts"."No.");
                SavingsAccounts.SETFILTER("Date Filter",DFilter);
                IF SavingsAccounts.FIND('-') THEN BEGIN
                
                SavingsAccounts.CALCFIELDS(SavingsAccounts."Balance (LCY)");
                IF (SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::Benevolent) OR
                //(SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::"Junior Savings") OR
                (SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::"Registration Fee") OR
                //(SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::"Msingi Bora") OR
                (SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::"Share Capital") THEN
                 CurrReport.SKIP;
                
                
                
                IF (SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::"Deposit Contribution") THEN BEGIN
                //CALCFIELDS(SavingsAccounts."Balance (LCY)");
                //IF SavingsAccounts."Product Type"='02' THEN BEGIN
                Shares:=(SavingsAccounts."Balance (LCY)");
                //MESSAGE('%1 %2 Shares',"Current Deposit","SACCO Account"."No.",Shares);
                
                IF Shares<=50000 THEN BEGIN
                BAL1:=BAL1+Shares;
                COUNT1:=COUNT1+1;
                END ELSE IF (Shares>50000.01) AND (Shares<=100000) THEN BEGIN
                BAL2:=BAL2+ Shares;
                COUNT2:=COUNT2+1;
                END ELSE IF (Shares>100000.01) AND (Shares<=300000) THEN BEGIN
                BAL3:=BAL3+ Shares;
                COUNT3:=COUNT3+1;
                END ELSE IF (Shares>300000.01) AND (Shares<=1000000) THEN BEGIN
                BAL4:=BAL4+ Shares;
                COUNT4:=COUNT4+1;
                END ELSE IF Shares>1000000 THEN BEGIN
                BAL5:=BAL5+ Shares;
                COUNT5:=COUNT5+1;
                END;
                
                
                END ELSE
                //Take care of other savings except fixed
                IF SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::" " THEN BEGIN
                //IF SavingsAccounts."Loan Disbursement Account"=TRUE THEN BEGIN
                //IF SavingsAccounts."Product Type"='505' THEN BEGIN
                //CALCFIELDS(SavingsAccounts."Balance (LCY)");
                //MESSAGE('%1 %2 non fixed',Balance,"SACCO Account"."No.");
                Balance:=(SavingsAccounts."Balance (LCY)");
                IF Balance<=50000 THEN BEGIN
                ABAL1:=ABAL1+ Balance;
                ACOUNT1:=ACOUNT1+1;
                END ELSE IF (Balance>50000.01) AND (Balance<=100000) THEN BEGIN
                ABAL2:=ABAL2+ Balance;
                ACOUNT2:=ACOUNT2+1;
                END ELSE IF (Balance>100000.01) AND (Balance<=300000) THEN BEGIN
                ABAL3:=ABAL3+ Balance;
                ACOUNT3:=ACOUNT3+1;
                END ELSE IF (Balance>300000.01) AND (Balance<=1000000) THEN BEGIN
                ABAL4:=ABAL4+ Balance;
                ACOUNT4:=ACOUNT4+1;
                END ELSE IF Balance>1000000 THEN BEGIN
                ABAL5:=ABAL5+ Balance;
                ACOUNT5:=ACOUNT5+1;
                END;
                
                END ELSE IF SavingsAccounts."Product Category"=SavingsAccounts."Product Category"::"Fixed Deposit" THEN BEGIN
                //END ELSE IF SavingsAccounts."Product Type"='506' THEN BEGIN
                //CALCFIELDS(SavingsAccounts."Balance (LCY)");
                //MESSAGE('%1 %2 Fixed',Balance,"SACCO Account"."No.");
                
                Fbalance:=SavingsAccounts."Balance (LCY)";
                IF  Fbalance>0 THEN BEGIN
                
                IF Fbalance<=50000 THEN BEGIN
                
                FABAL1:=FABAL1+ Fbalance;
                FACOUNT1:=FACOUNT1+1;
                END ELSE IF (Fbalance>50000.01) AND (Fbalance<=100000) THEN BEGIN
                FABAL2:=FABAL2+ Fbalance;
                FACOUNT2:=FACOUNT2+1;
                END ELSE IF (Fbalance>100000.01) AND (Fbalance<=300000) THEN BEGIN
                FABAL3:=FABAL3+ Fbalance;
                FACOUNT3:=FACOUNT3+1;
                END ELSE IF (Fbalance>300000.01) AND (Fbalance<=1000000) THEN BEGIN
                FABAL4:=FABAL4+ Fbalance;
                FACOUNT4:=FACOUNT4+1;
                END ELSE IF Fbalance>1000000 THEN BEGIN
                FABAL5:=FABAL5+ Fbalance;
                FACOUNT5:=FACOUNT5+1;
                END;
                END;
                
                END;
                END;
                
                //Take care of fixed
                
                
                GrandTotal:=BAL1+BAL2+BAL3+BAL4+BAL5+ABAL1+ABAL2+ABAL3+ABAL4+ABAL5+FABAL1+FABAL2+FABAL3+FABAL4+FABAL5;
                Grandcount:=COUNT1+COUNT2+COUNT3+COUNT4+COUNT5+ACOUNT1+ACOUNT2+ACOUNT3+ACOUNT4+ACOUNT5
                +FACOUNT1+FACOUNT2+FACOUNT3+FACOUNT4+FACOUNT5;
                  //MESSAGE('Total Count %1 Total Bal%2',GrandTotal,Grandcount);
                //new code
                */

            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo1.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Less50000: Decimal;
        "50000 to 10000": Decimal;
        "10000 to 300000": Decimal;
        "300000 to 1000000": Decimal;
        "Over 1000000": Decimal;
        Account: Record "Savings Accounts";
        SavingsAccounts: Record "Savings Accounts";
        "Less50000-a/c": Decimal;
        "50000 to 100000a/c": Decimal;
        "300000 to 1000000a/c": Decimal;
        "over 1000000a/c": Decimal;
        cust: Record Members;
        Shares: Decimal;
        BAL1: Decimal;
        BAL2: Decimal;
        BAL3: Decimal;
        BAL4: Decimal;
        BAL5: Decimal;
        COUNT1: Integer;
        COUNT2: Integer;
        COUNT3: Integer;
        COUNT4: Integer;
        COUNT5: Integer;
        ABAL1: Decimal;
        ABAL2: Decimal;
        ABAL3: Decimal;
        ABAL4: Decimal;
        ABAL5: Decimal;
        ACOUNT1: Integer;
        ACOUNT2: Integer;
        ACOUNT3: Integer;
        ACOUNT4: Integer;
        ACOUNT5: Integer;
        Balance: Decimal;
        FABAL1: Decimal;
        FABAL2: Decimal;
        FABAL3: Decimal;
        FABAL4: Decimal;
        FABAL5: Decimal;
        FACOUNT1: Integer;
        FACOUNT2: Integer;
        FACOUNT3: Integer;
        FACOUNT4: Integer;
        FACOUNT5: Integer;
        Fbalance: Decimal;
        TotalBal: Decimal;
        TotalCount: Integer;
        CompanyInfo1: Record "Company Information";
        ABAL: Decimal;
        ACOUNT: Integer;
        dates: Date;
        FromDateS: Text[30];
        DateFilter: Text[30];
        DFilter: Text[50];
        ASAT: Date;
        Company: Record "Company Information";
        GrandTotal: Decimal;
        Grandcount: Integer;
}
