#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532027 DVII
{

    trigger OnRun()
    begin
    end;

    var
        GeneralSetUp: Record "General Set-Up";
        DividendSetUp: Record "Dividend SetUp";
        Defaulter: Boolean;
        LoanApps: Record Loans;
        SavingsAccounts: Record "Savings Accounts";
        SavingsAccountNo: Code[20];
        SavingsProductID: Code[20];
        SavingsProductName: Text;
        RunBal: Decimal;
        DividendProgression: Record "Dividend Progression";
        CAmount: Decimal;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        TieredChargesLines: Record "Tiered Charges Lines";
        GlobalDim1: Code[20];
        GlobalDim2: Code[20];
        EntrNo: Integer;
        Temp: Record "Banking User Template";
        GenJLine: Record "Gen. Journal Line";
        AccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        PostingJnl: Codeunit "Journal Posting";
        TransactionTypes: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        TopupShares: label 'Topup Share Capital :-';
        DividendEarned: label 'Dividend Earned :-';
        DividendDeductions: label 'Dividend Deductions :-';
        LoanInterest: label 'Loan Interest :-';
        LoanBills: label 'Loan Bill :-';
        LoanPrincipal: label 'Loan Principal :-';
        TransactionCharge: label 'Transaction Charge :-';
        ExciseDuty: label 'Excise Duty :-';
        GeneratepostLines: label 'Create Posting Lines :';
        MessageTxt: label 'Successfully processed.';
        Jtemplate: Code[10];
        JBatch: Code[10];
        DividendPostingBuffer: Record "Dividend Posting Buffer";
        ProductFactory: Record "Product Factory";
        blockedacc: Record "Savings Accounts";


    procedure PostDiv(CustMembrNo: Code[20];DocumentNo: Code[10];ExtDocumentNo: Code[10])
    var
        CustMembr: Record Members;
    begin
        DividendSetUp.Get;
        
        Temp.Get(UserId);
        Temp.TestField("Cashier Journal Template"); Temp.TestField("Cashier Journal Batch");
        JBatch:=Temp."Cashier Journal Batch";Jtemplate:=Temp."Cashier Journal Template";
        
        
        GenJLine.SetRange("Journal Batch Name",JBatch);
        GenJLine.SetRange("Journal Template Name",Jtemplate);
        if GenJLine.FindLast then
         EntrNo:=GenJLine."Line No.";
        
        
        //MESSAGE('%1 and %2',Temp."Cashier Journal Batch",Temp."Cashier Journal Template");
        //EntrNo:=100;
        //**WITH CustMembr DO BEGIN
          CustMembr.Reset;
          CustMembr.SetRange("No.",CustMembrNo);
          if CustMembr.Find('-') then begin
         //**REPEAT
        
         GlobalDim1:= CustMembr."Global Dimension 1 Code";
         GlobalDim2:= CustMembr."Global Dimension 2 Code";
         RunBal:=0;
        
        //++++++++++++++++++++Geting Savings Accounts
         SavingsAccounts.Reset;
         SavingsAccounts.SetRange(SavingsAccounts."Member No.",CustMembr."No.");
         SavingsAccounts.SetFilter(SavingsAccounts."Loan Disbursement Account",'%1',true);
         if SavingsAccounts.Find('+') then begin
          SavingsAccountNo:=SavingsAccounts."No."; SavingsProductID:=SavingsAccounts."Product Type"; SavingsProductName:=SavingsAccounts."Product Name";
         end;
        //++++++++++++++++++++
        
        //++++++++++++++++++++++++++++++++++++Posting Enteries From buffer
              DividendPostingBuffer.Reset;
              DividendPostingBuffer.SetRange("Member No.",CustMembr."No.");
              DividendPostingBuffer.SetRange(Posted,false);
              if DividendPostingBuffer.Find('-') then begin
                repeat
                  if DividendPostingBuffer."Account Type"=DividendPostingBuffer."account type"::Savings then begin
                    if blockedacc.Get(DividendPostingBuffer."Account No.") then begin
                     // IF (blockstatus<>blockstatus::All) AND (status<>status::Closed) THEN CurrReport.SKIP;
                      if (blockedacc.Blocked<>blockedacc.Blocked::All) and (blockedacc.Status<>blockedacc.Status::Closed) then begin
                    EntrNo+=1;
                    GenJLine.Init;
                    GenJLine."Line No.":=EntrNo;
                    GenJLine."Journal Template Name":=Jtemplate;
                    GenJLine."Journal Batch Name":=JBatch;
                    GenJLine."Posting Date":=Today;
                    GenJLine."Document No.":=DocumentNo;
                    GenJLine."Account Type":=DividendPostingBuffer."Account Type";
                    GenJLine.Validate(GenJLine."Account No.",DividendPostingBuffer."Account No.");
                    GenJLine.Description:=PadStr(DividendPostingBuffer.Description + CustMembr."No."+'-'+CustMembr.Name,50);
                    GenJLine."Member No.":=CustMembr."No.";
                    GenJLine.Validate(GenJLine.Amount,DividendPostingBuffer.Amount);
                    GenJLine."Transaction Type":=DividendPostingBuffer."Transaction Type";
                    GenJLine."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type";
                    GenJLine.Validate("Bal. Account No.",DividendPostingBuffer."Bal. Account No.");
                    GenJLine.Validate(GenJLine."Loan No",DividendPostingBuffer."Loan No");
                    GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                    GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                    if GenJLine.Amount <>0 then
                      GenJLine.Insert;
                    end;
                    end;
                    end else if DividendPostingBuffer."Account Type"=DividendPostingBuffer."account type"::Credit then begin//End of Saving Accounts
                      if LoanApps.Get(DividendPostingBuffer."Loan No") then begin
        
                        RunBal:=Abs(DividendPostingBuffer.Amount);
        
                        LoanApps.CalcFields("Outstanding Balance","Outstanding Interest");
                        if LoanApps."Outstanding Interest">0 then begin
                            if (DividendPostingBuffer."Transaction Type"=DividendPostingBuffer."transaction type"::"Interest Paid") then begin
                          EntrNo+=1;
                          GenJLine.Init;
                          GenJLine."Line No.":=EntrNo;
                          GenJLine."Journal Template Name":=Jtemplate;
                          GenJLine."Journal Batch Name":=JBatch;
                          GenJLine."Posting Date":=Today;
                          GenJLine."Document No.":=DocumentNo;
                          GenJLine."Account Type":=DividendPostingBuffer."Account Type";
                          GenJLine.Validate(GenJLine."Account No.",DividendPostingBuffer."Account No.");
                          GenJLine.Description:=PadStr(DividendPostingBuffer.Description + CustMembr."No."+'-'+CustMembr.Name,50);
                          GenJLine."Member No.":=CustMembr."No.";
                          if RunBal>LoanApps."Outstanding Interest" then
                            GenJLine.Validate(GenJLine.Amount,-LoanApps."Outstanding Interest")
                          else
                            GenJLine.Validate(GenJLine.Amount,-RunBal);
                          GenJLine."Transaction Type":=GenJLine."transaction type"::"Interest Paid";
                          GenJLine."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type";
                          //GenJLine.VALIDATE("Bal. Account No.",DividendPostingBuffer."Bal. Account No.");
                          GenJLine.Validate(GenJLine."Loan No",DividendPostingBuffer."Loan No");
                          GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                          GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                          if GenJLine.Amount <>0 then
                          GenJLine.Insert;
                           RunBal-=Abs(GenJLine.Amount);
                          end;
                         end;
                         if RunBal>0 then begin
                          if LoanApps."Outstanding Balance">0 then begin
                            //Repayments
                            if (DividendPostingBuffer."Transaction Type"=DividendPostingBuffer."transaction type"::Repayment) then begin
                            EntrNo+=1;
                             // ERROR('stop');
                            GenJLine.Init;
                            GenJLine."Line No.":=EntrNo;
                            GenJLine."Journal Template Name":=Jtemplate;
                            GenJLine."Journal Batch Name":=JBatch;
                            GenJLine."Posting Date":=Today;
                            GenJLine."Document No.":=DocumentNo;
                            GenJLine."Account Type":=DividendPostingBuffer."Account Type";
                            GenJLine.Validate(GenJLine."Account No.",DividendPostingBuffer."Account No.");
                            GenJLine.Description:=PadStr(DividendPostingBuffer.Description + CustMembr."No."+'-'+CustMembr.Name,50);
                            GenJLine."Member No.":=CustMembr."No.";
                            if RunBal>LoanApps."Outstanding Balance" then
                              GenJLine.Validate(GenJLine.Amount,-LoanApps."Outstanding Balance")
                            else
                              GenJLine.Validate(GenJLine.Amount,-RunBal);
                            GenJLine."Transaction Type":=GenJLine."transaction type"::Repayment;
                            GenJLine."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type";
                            //GenJLine.VALIDATE("Bal. Account No.",DividendPostingBuffer."Bal. Account No.");
                            GenJLine.Validate(GenJLine."Loan No",DividendPostingBuffer."Loan No");
                            GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                            GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                            if GenJLine.Amount <>0 then
                            GenJLine.Insert;
                            end;
                            end;
                            //Clear Bills
                         /*   EntrNo+=1;
                            GenJLine.INIT;
                            GenJLine."Line No.":=EntrNo;
                            GenJLine."Journal Template Name":=Jtemplate;
                            GenJLine."Journal Batch Name":=JBatch;
                            GenJLine."Posting Date":=TODAY;
                            GenJLine."Document No.":=DocumentNo;
                            GenJLine."Account Type":=DividendPostingBuffer."Account Type";
                            GenJLine.VALIDATE(GenJLine."Account No.",DividendPostingBuffer."Account No.");
                            GenJLine.Description:=PADSTR(DividendPostingBuffer.Description + CustMembr."No."+'-'+CustMembr.Name,50);
                            GenJLine."Member No.":=CustMembr."No.";
                            IF RunBal>LoanApps."Outstanding Balance" THEN
                              GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Balance")
                            ELSE
                              GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                            GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                            GenJLine."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type";
                            IF ProductFactory.GET(DividendPostingBuffer."Product Type") THEN
                            GenJLine.VALIDATE("Bal. Account No.",ProductFactory."Bill Account Paid");
                            GenJLine.VALIDATE(GenJLine."Loan No",DividendPostingBuffer."Loan No");
                            GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                            GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                            IF GenJLine.Amount <>0 THEN
                            GenJLine.INSERT;
                            RunBal-=ABS(GenJLine.Amount);*/
                            end;
                        end;
                       /* IF RunBal>0 THEN BEGIN
        
                            EntrNo+=1;
                            GenJLine.INIT;
                            GenJLine."Line No.":=EntrNo;
                            GenJLine."Journal Template Name":=Jtemplate;
                            GenJLine."Journal Batch Name":=JBatch;
                            GenJLine."Posting Date":=TODAY;
                            GenJLine."Document No.":=DocumentNo;
                            GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                            GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccountNo);
                            GenJLine.Description:=PADSTR(DividendPostingBuffer.Description+'-Excess-' + CustMembr."No."+'-'+CustMembr.Name,50);
                            GenJLine."Member No.":=CustMembr."No.";
                            GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                            GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                            GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                            IF GenJLine.Amount <>0 THEN
                            GenJLine.INSERT;
                          END;Excess After loan Clear
                          */
                       end else begin;//End of Credits Account
                       if DividendPostingBuffer."Account Type"=DividendPostingBuffer."account type"::"G/L Account" then begin
                            EntrNo+=1;
                            GenJLine.Init;
                            GenJLine."Line No.":=EntrNo;
                            GenJLine."Journal Template Name":=Jtemplate;
                            GenJLine."Journal Batch Name":=JBatch;
                            GenJLine."Posting Date":=Today;
                            GenJLine."Document No.":=DocumentNo;
                            GenJLine."Account Type":=DividendPostingBuffer."Account Type";
                            GenJLine.Validate(GenJLine."Account No.",DividendPostingBuffer."Account No.");
                            GenJLine.Description:=PadStr(DividendPostingBuffer.Description + CustMembr."No."+'-'+CustMembr.Name,50);
                            GenJLine."Member No.":=CustMembr."No.";
                            GenJLine.Validate(GenJLine.Amount,DividendPostingBuffer.Amount);
                            GenJLine."Transaction Type":=DividendPostingBuffer."Transaction Type";
                            GenJLine."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type";
                            GenJLine.Validate("Bal. Account No.",DividendPostingBuffer."Bal. Account No.");
                            GenJLine.Validate(GenJLine."Loan No",DividendPostingBuffer."Loan No");
                            GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                            GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                            if GenJLine.Amount <>0 then
                              GenJLine.Insert;
                              end;
                          end;
                          DividendPostingBuffer.Posted:=true;
                          DividendPostingBuffer.Modify;
                until DividendPostingBuffer.Next=0;
               end;//Populate to Journal
              // DividendProgression
        
         /*
         //---------------------------------------
         Defaulter:=FALSE;
         LoanApps.RESET;
         LoanApps.SETRANGE(LoanApps."Member No.",CustMembr."No.");
         LoanApps.SETFILTER(LoanApps."Loans Category-SASRA",'%1',LoanApps."Loans Category-SASRA"::Loss);
         IF LoanApps.FINDFIRST THEN BEGIN
         LoanApps.CALCFIELDS("Outstanding Interest","Outstanding Bills","Outstanding Balance");
         IF (LoanApps."Outstanding Interest" >0) OR (LoanApps."Outstanding Bills" >0) OR
            (LoanApps."Outstanding Balance" >0) THEN
         Defaulter:=TRUE;
         END; //Identify Loan Defaulter
        
         //-----------------------------------------
         RunBal:=0;
         DividendProgression.RESET;
         DividendProgression.SETRANGE(DividendProgression."Member No",CustMembr."No.");
         IF DividendProgression.FIND('-') THEN BEGIN
         DividendProgression.CALCSUMS(DividendProgression."Net Dividends");
         RunBal:=DividendProgression."Net Dividends"; //Member Dividend earned
        
         //-----------------------------------------
         CAmount:=0;
         TransactionCharges.RESET;
         TransactionCharges.SETRANGE(TransactionCharges."Transaction Type",DividendSetUp."Transaction Type");
         IF TransactionCharges.FIND('-') THEN BEGIN
          REPEAT
           IF TransactionCharges."Charge Type"=TransactionCharges."Charge Type"::"% of Amount" THEN
            CAmount += (RunBal*TransactionCharges."Percentage of Amount")*0.01
           ELSE
            CAmount += TransactionCharges."Charge Amount";
        
           IF TransactionCharges."Charge Type" = TransactionCharges."Charge Type"::Staggered THEN BEGIN
           TransactionCharges.TESTFIELD(TransactionCharges."Staggered Charge Code");
           TieredChargesLines.RESET;
           TieredChargesLines.SETRANGE(TieredChargesLines.Code,TransactionCharges."Staggered Charge Code");
           IF TieredChargesLines.FIND('-') THEN BEGIN
            REPEAT
             IF (RunBal >= TieredChargesLines."Lower Limit") AND (RunBal <= TieredChargesLines."Upper Limit") THEN BEGIN
              IF TieredChargesLines."Use Percentage" THEN
               CAmount += RunBal*TieredChargesLines.Percentage*0.01
              ELSE
               CAmount += TieredChargesLines."Charge Amount";
              END;
            UNTIL TieredChargesLines.NEXT =0;
            END;
           END;
          UNTIL TransactionCharges.NEXT = 0;
          TCharges:=CAmount;
          END;
         END;
        
         //---------------------------------------
         IF (RunBal - TCharges - (TCharges*(GeneralSetUp."Excise Duty (%)"/100))) >0 THEN BEGIN
        
         SavingsAccounts.RESET;
         SavingsAccounts.SETRANGE(SavingsAccounts."Member No.",CustMembr."No.");
         SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
         IF SavingsAccounts.FIND('-') THEN BEGIN
        
           SavingsAccountNo:=SavingsAccounts."No.";
           SavingsProductID:=SavingsAccounts."Product Type";
           SavingsProductName:=SavingsAccounts."Product Name";
        
           EntrNo+=1;
           GenJLine.INIT;
           GenJLine."Line No.":=EntrNo;
           GenJLine."Journal Template Name":=Jtemplate;
           GenJLine."Journal Batch Name":=JBatch;
           GenJLine."Posting Date":=TODAY;
           GenJLine."Document No.":=DocumentNo;
           GenJLine."Account Type":=GenJLine."Account Type"::Savings;
           GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
           GenJLine.Description:=PADSTR(DividendEarned + CustMembr."No."+'-'+CustMembr.Name,50);
           GenJLine."Member No.":=CustMembr."No.";
           GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
           GenJLine.VALIDATE(GenJLine."Loan No",'');
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
           IF GenJLine.Amount <>0 THEN
           GenJLine.INSERT;
        
           IF (RunBal - TCharges - (TCharges*(GeneralSetUp."Excise Duty (%)"/100))) > DividendSetUp."Min. Capitalized Method" THEN BEGIN
        
           EntrNo+=1;
           GenJLine.INIT;
           GenJLine."Line No.":=EntrNo;
           GenJLine."Journal Template Name":=Jtemplate;
           GenJLine."Journal Batch Name":=JBatch;
           GenJLine."Posting Date":=TODAY;
           GenJLine."Document No.":=DocumentNo;
           GenJLine."Account Type":=GenJLine."Account Type"::Savings;
           GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
           GenJLine.Description:=PADSTR(TransactionCharge + CustMembr."No."+'-'+CustMembr.Name,50);
           GenJLine."Member No.":=CustMembr."No.";
           GenJLine.VALIDATE(GenJLine.Amount,TCharges);
           GenJLine.VALIDATE(GenJLine."Loan No",'');
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
           GenJLine."Bal. Account Type":=GenJLine."Bal. Account Type"::"G/L Account";
           GenJLine.VALIDATE(GenJLine."Bal. Account No.",TransactionCharges."G/L Account");
           IF GenJLine.Amount <>0 THEN
           GenJLine.INSERT;
        
           GeneralSetUp.GET;
        
           EntrNo+=1;
           GenJLine.INIT;
           GenJLine."Line No.":=EntrNo;
           GenJLine."Journal Template Name":=Jtemplate;
           GenJLine."Journal Batch Name":=JBatch;
           GenJLine."Posting Date":=TODAY;
           GenJLine."Document No.":=DocumentNo;
           GenJLine."Account Type":=GenJLine."Account Type"::Savings;
           GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
           GenJLine.Description:=PADSTR(ExciseDuty + CustMembr."No."+'-'+CustMembr.Name,50);
           GenJLine."Member No.":=CustMembr."No.";
           GenJLine.VALIDATE(GenJLine.Amount,TCharges*(GeneralSetUp."Excise Duty (%)"/100));
           GenJLine.VALIDATE(GenJLine."Loan No",'');
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
           GenJLine."Bal. Account Type":=GenJLine."Bal. Account Type"::"G/L Account";
           GenJLine.VALIDATE(GenJLine."Bal. Account No.",GeneralSetUp."Excise Duty G/L");
           IF GenJLine.Amount <>0 THEN
           GenJLine.INSERT;
           RunBal-=ABS(-GenJLine.Amount);
           END;
         END;
        
        
           LoanApps.RESET;
           LoanApps.SETRANGE("Member No.",CustMembr."No.");
           IF LoanApps.FIND('-') THEN BEGIN
            REPEAT
            LoanApps.CALCFIELDS("Outstanding Interest","Outstanding Bills","Outstanding Balance");
             CASE LoanApps."Recovery Mode" OF
               LoanApps."Recovery Mode"::Dividend :BEGIN
                IF LoanApps."Outstanding Interest" >0 THEN BEGIN
                EntrNo+=1;
                GenJLine.INIT;
                GenJLine."Line No.":=EntrNo;
                GenJLine."Journal Template Name":=Jtemplate;
                GenJLine."Journal Batch Name":=JBatch;
                GenJLine."Posting Date":=TODAY;
                GenJLine."Document No.":=DocumentNo;
                GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                GenJLine.Description:=PADSTR(LoanInterest + CustMembr."No."+'-'+CustMembr.Name,50);
                GenJLine."Member No.":=CustMembr."No.";
                IF RunBal > LoanApps."Outstanding Interest" THEN
                GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Interest")
                ELSE
                GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                GenJLine."Transaction Type":=GenJLine."Transaction Type"::"Interest Paid";
                GenJLine.VALIDATE(GenJLine."Loan No",'');
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                IF GenJLine.Amount <>0 THEN
                GenJLine.INSERT;
                RunBal-=ABS(-GenJLine.Amount);
                END; //Loan Interest
        
                IF LoanApps."Outstanding Bills" >0 THEN BEGIN
                EntrNo+=1;
                GenJLine.INIT;
                GenJLine."Line No.":=EntrNo;
                GenJLine."Journal Template Name":=Jtemplate;
                GenJLine."Journal Batch Name":=JBatch;
                GenJLine."Posting Date":=TODAY;
                GenJLine."Document No.":=DocumentNo;
                GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                GenJLine.Description:=PADSTR(LoanBills + CustMembr."No."+'-'+CustMembr.Name,50);
                GenJLine."Member No.":=CustMembr."No.";
                IF RunBal > LoanApps."Outstanding Bills" THEN
                GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Bills")
                ELSE
                GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                GenJLine.VALIDATE(GenJLine."Loan No",'');
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                IF GenJLine.Amount <>0 THEN
                GenJLine.INSERT;
        
                EntrNo+=1;
                GenJLine.INIT;
                GenJLine."Line No.":=EntrNo;
                GenJLine."Journal Template Name":=Jtemplate;
                GenJLine."Journal Batch Name":=JBatch;
                GenJLine."Posting Date":=TODAY;
                GenJLine."Document No.":=DocumentNo;
                GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                GenJLine.Description:=PADSTR(LoanPrincipal + CustMembr."No."+'-'+CustMembr.Name,50);
                GenJLine."Member No.":=CustMembr."No.";
                IF RunBal > LoanApps."Outstanding Bills" THEN
                GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Bills")
                ELSE
                GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                GenJLine."Transaction Type":=GenJLine."Transaction Type"::Repayment;
                GenJLine.VALIDATE(GenJLine."Loan No",'');
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                IF GenJLine.Amount <>0 THEN
                GenJLine.INSERT;
                RunBal-=ABS(-GenJLine.Amount);
                END; //Loan Bill & Principal
               END;//Recovery mode Dividend
        
               //IF (LoanApps."Recovery Mode" IN [LoanApps."Recovery Mode"::Checkoff, LoanApps."Recovery Mode"::Dividend]) THEN
        
               LoanApps."Recovery Mode"::" ", LoanApps."Recovery Mode"::"Fixed Deposit",
               LoanApps."Recovery Mode"::Salary : BEGIN
                 CASE Defaulter OF
                   Defaulter : BEGIN
                    IF DividendSetUp."Defaulter Recovery" THEN BEGIN
        
                    IF LoanApps."Outstanding Interest" >0 THEN BEGIN
                    EntrNo+=1;
                    GenJLine.INIT;
                    GenJLine."Line No.":=EntrNo;
                    GenJLine."Journal Template Name":=Jtemplate;
                    GenJLine."Journal Batch Name":=JBatch;
                    GenJLine."Posting Date":=TODAY;
                    GenJLine."Document No.":=DocumentNo;
                    GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                    GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                    GenJLine.Description:=PADSTR(LoanInterest + CustMembr."No."+'-'+CustMembr.Name,50);
                    GenJLine."Member No.":=CustMembr."No.";
                    IF RunBal > LoanApps."Outstanding Interest" THEN
                    GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Interest")
                    ELSE
                    GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                    GenJLine."Transaction Type":=GenJLine."Transaction Type"::"Interest Paid";
                    GenJLine.VALIDATE(GenJLine."Loan No",'');
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                    IF GenJLine.Amount <>0 THEN
                    GenJLine.INSERT;
                    RunBal-=ABS(-GenJLine.Amount);
                    END; //Loan Interest
        
                    IF LoanApps."Outstanding Bills" >0 THEN BEGIN
                    EntrNo+=1;
                    GenJLine.INIT;
                    GenJLine."Line No.":=EntrNo;
                    GenJLine."Journal Template Name":=Jtemplate;
                    GenJLine."Journal Batch Name":=JBatch;
                    GenJLine."Posting Date":=TODAY;
                    GenJLine."Document No.":=DocumentNo;
                    GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                    GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                    GenJLine.Description:=PADSTR(LoanBills + CustMembr."No."+'-'+CustMembr.Name,50);
                    GenJLine."Member No.":=CustMembr."No.";
                    IF RunBal > LoanApps."Outstanding Bills" THEN
                    GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Bills")
                    ELSE
                    GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                    GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                    GenJLine.VALIDATE(GenJLine."Loan No",'');
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                    IF GenJLine.Amount <>0 THEN
                    GenJLine.INSERT;
        
                    EntrNo+=1;
                    GenJLine.INIT;
                    GenJLine."Line No.":=EntrNo;
                    GenJLine."Journal Template Name":=Jtemplate;
                    GenJLine."Journal Batch Name":=JBatch;
                    GenJLine."Posting Date":=TODAY;
                    GenJLine."Document No.":=DocumentNo;
                    GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                    GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                    GenJLine.Description:=PADSTR(LoanPrincipal + CustMembr."No."+'-'+CustMembr.Name,50);
                    GenJLine."Member No.":=CustMembr."No.";
                    IF RunBal > LoanApps."Outstanding Bills" THEN
                    GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Bills")
                    ELSE
                    GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                    GenJLine."Transaction Type":=GenJLine."Transaction Type"::Repayment;
                    GenJLine.VALIDATE(GenJLine."Loan No",'');
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                    IF GenJLine.Amount <>0 THEN
                    GenJLine.INSERT;
                    RunBal-=ABS(-GenJLine.Amount);
                    END; //Loan Bill & Principal
        
                    IF LoanApps."Outstanding Balance" >0 THEN BEGIN
                    EntrNo+=1;
                    GenJLine.INIT;
                    GenJLine."Line No.":=EntrNo;
                    GenJLine."Journal Template Name":=Jtemplate;
                    GenJLine."Journal Batch Name":=JBatch;
                    GenJLine."Posting Date":=TODAY;
                    GenJLine."Document No.":=DocumentNo;
                    GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                    GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                    GenJLine.Description:=PADSTR(LoanBills + CustMembr."No."+'-'+CustMembr.Name,50);
                    GenJLine."Member No.":=CustMembr."No.";
                    IF RunBal > LoanApps."Outstanding Balance" THEN
                    GenJLine.VALIDATE(GenJLine.Amount,LoanApps."Outstanding Balance")
                    ELSE
                    GenJLine.VALIDATE(GenJLine.Amount,RunBal);
                    GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                    GenJLine.VALIDATE(GenJLine."Loan No",'');
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                    IF GenJLine.Amount <>0 THEN
                    GenJLine.INSERT;
        
                    EntrNo+=1;
                    GenJLine.INIT;
                    GenJLine."Line No.":=EntrNo;
                    GenJLine."Journal Template Name":=Jtemplate;
                    GenJLine."Journal Batch Name":=JBatch;
                    GenJLine."Posting Date":=TODAY;
                    GenJLine."Document No.":=DocumentNo;
                    GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                    GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                    GenJLine.Description:=PADSTR(LoanBills + CustMembr."No."+'-'+CustMembr.Name,50);
                    GenJLine."Member No.":=CustMembr."No.";
                    IF RunBal > LoanApps."Outstanding Balance" THEN
                    GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Balance")
                    ELSE
                    GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                    GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                    GenJLine.VALIDATE(GenJLine."Loan No",'');
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                    IF GenJLine.Amount <>0 THEN
                    GenJLine.INSERT;
        
                    EntrNo+=1;
                    GenJLine.INIT;
                    GenJLine."Line No.":=EntrNo;
                    GenJLine."Journal Template Name":=Jtemplate;
                    GenJLine."Journal Batch Name":=JBatch;
                    GenJLine."Posting Date":=TODAY;
                    GenJLine."Document No.":=DocumentNo;
                    GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                    GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                    GenJLine.Description:=PADSTR(LoanPrincipal + CustMembr."No."+'-'+CustMembr.Name,50);
                    GenJLine."Member No.":=CustMembr."No.";
                    IF RunBal > LoanApps."Outstanding Balance" THEN
                    GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Balance")
                    ELSE
                    GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                    GenJLine."Transaction Type":=GenJLine."Transaction Type"::Repayment;
                    GenJLine.VALIDATE(GenJLine."Loan No",'');
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                    GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                    IF GenJLine.Amount <>0 THEN
                    GenJLine.INSERT;
                    RunBal-=ABS(-GenJLine.Amount);
                    END;//Loan Balance
        
                     END;//Defaulter
                     END;
        
                NOT Defaulter : BEGIN
                IF DividendSetUp."Loan Arrears Recovery" THEN BEGIN
        
                IF LoanApps."Outstanding Interest" >0 THEN BEGIN
                EntrNo+=1;
                GenJLine.INIT;
                GenJLine."Line No.":=EntrNo;
                GenJLine."Journal Template Name":=Jtemplate;
                GenJLine."Journal Batch Name":=JBatch;
                GenJLine."Posting Date":=TODAY;
                GenJLine."Document No.":=DocumentNo;
                GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                GenJLine.Description:=PADSTR(LoanInterest + CustMembr."No."+'-'+CustMembr.Name,50);
                GenJLine."Member No.":=CustMembr."No.";
                IF RunBal > LoanApps."Outstanding Interest" THEN
                GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Interest")
                ELSE
                GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                GenJLine."Transaction Type":=GenJLine."Transaction Type"::"Interest Paid";
                GenJLine.VALIDATE(GenJLine."Loan No",'');
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                IF GenJLine.Amount <>0 THEN
                GenJLine.INSERT;
                RunBal-=ABS(-GenJLine.Amount);
                END; //Loan Interest
        
                IF LoanApps."Outstanding Bills" >0 THEN BEGIN
                EntrNo+=1;
                GenJLine.INIT;
                GenJLine."Line No.":=EntrNo;
                GenJLine."Journal Template Name":=Jtemplate;
                GenJLine."Journal Batch Name":=JBatch;
                GenJLine."Posting Date":=TODAY;
                GenJLine."Document No.":=DocumentNo;
                GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                GenJLine.Description:=PADSTR(LoanBills + CustMembr."No."+'-'+CustMembr.Name,50);
                GenJLine."Member No.":=CustMembr."No.";
                IF RunBal > LoanApps."Outstanding Bills" THEN
                GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Bills")
                ELSE
                GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                GenJLine.VALIDATE(GenJLine."Loan No",'');
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                IF GenJLine.Amount <>0 THEN
                GenJLine.INSERT;
        
                EntrNo+=1;
                GenJLine.INIT;
                GenJLine."Line No.":=EntrNo;
                GenJLine."Journal Template Name":=Jtemplate;
                GenJLine."Journal Batch Name":=JBatch;
                GenJLine."Posting Date":=TODAY;
                GenJLine."Document No.":=DocumentNo;
                GenJLine."Account Type":=GenJLine."Account Type"::Savings;
                GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
                GenJLine.Description:=PADSTR(LoanPrincipal + CustMembr."No."+'-'+CustMembr.Name,50);
                GenJLine."Member No.":=CustMembr."No.";
                IF RunBal > LoanApps."Outstanding Bills" THEN
                GenJLine.VALIDATE(GenJLine.Amount,-LoanApps."Outstanding Bills")
                ELSE
                GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
                GenJLine."Transaction Type":=GenJLine."Transaction Type"::Repayment;
                GenJLine.VALIDATE(GenJLine."Loan No",'');
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                IF GenJLine.Amount <>0 THEN
                GenJLine.INSERT;
                RunBal-=ABS(-GenJLine.Amount);
                //**!!!!!Advice Loan
                AdviceLoan(LoanApps,ABS(-GenJLine.Amount));
                END;//Loan Bill & Principal
               END;//Non Defaulter
               END;
                  END;//Case Defaulter
                 END; //Recovery mode Others
             END
            UNTIL LoanApps.NEXT=0;
           END;//Loans
        
        //--------------------------------
           IF RunBal <= DividendSetUp."Min. Capitalized Method" THEN BEGIN
           SavingsAccounts.RESET;
           SavingsAccounts.SETRANGE(SavingsAccounts."Member No.",CustMembr."No.");
           SavingsAccounts.SETFILTER(SavingsAccounts."Loan Disbursement Account",'%1',TRUE);
           IF SavingsAccounts.FIND('-') THEN BEGIN
        
           SavingsAccountNo:=SavingsAccounts."No.";
           SavingsProductID:=SavingsAccounts."Product Type";
           SavingsProductName:=SavingsAccounts."Product Name";
        
           EntrNo+=1;
           GenJLine.INIT;
           GenJLine."Line No.":=EntrNo;
           GenJLine."Journal Template Name":=Jtemplate;
           GenJLine."Journal Batch Name":=JBatch;
           GenJLine."Posting Date":=TODAY;
           GenJLine."Document No.":=DocumentNo;
           GenJLine."Account Type":=GenJLine."Account Type"::Savings;
           GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
           GenJLine.Description:=PADSTR(DividendEarned + CustMembr."No."+'-'+CustMembr.Name,50);
           GenJLine."Member No.":=CustMembr."No.";
           GenJLine.VALIDATE(GenJLine.Amount,-RunBal);
           GenJLine.VALIDATE(GenJLine."Loan No",'');
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
           IF GenJLine.Amount <>0 THEN
           GenJLine.INSERT;
        
           EntrNo+=1;
           GenJLine.INIT;
           GenJLine."Line No.":=EntrNo;
           GenJLine."Journal Template Name":=Jtemplate;
           GenJLine."Journal Batch Name":=JBatch;
           GenJLine."Posting Date":=TODAY;
           GenJLine."Document No.":=DocumentNo;
           GenJLine."Account Type":=GenJLine."Account Type"::Savings;
           GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
           GenJLine.Description:=PADSTR(TransactionCharge + CustMembr."No."+'-'+CustMembr.Name,50);
           GenJLine."Member No.":=CustMembr."No.";
           GenJLine.VALIDATE(GenJLine.Amount,TCharges);
           GenJLine.VALIDATE(GenJLine."Loan No",'');
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
           GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
           GenJLine."Bal. Account Type":=GenJLine."Bal. Account Type"::"G/L Account";
           GenJLine.VALIDATE(GenJLine."Bal. Account No.",TransactionCharges."G/L Account");
           IF GenJLine.Amount <>0 THEN
           GenJLine.INSERT;
           END;
           END;
         END; //Avialable dividend
         */
         //*UNTIL CustMembr.NEXT=0;
        end; //With statement
        
        
        //**MESSAGE(MessageTxt);

    end;

    local procedure AdviceLoan(Loans: Record Loans;LoanAmount: Decimal)
    var
        iEntryNo: Integer;
        CheckoffAdvice: Record "Checkoff Advice Line";
        PaymentMethods: Record "Payment Methods";
        Memb: Record Members;
    begin
        Loans.CalcFields(Loans."Outstanding Balance");
        iEntryNo:=0;
        CheckoffAdvice.Reset;
        CheckoffAdvice.SetRange(CheckoffAdvice."Advice Date",Today);
        CheckoffAdvice.SetRange(CheckoffAdvice."Loan No.",Loans."Loan No.");
        if CheckoffAdvice.Find('-') then
          CheckoffAdvice.DeleteAll;

        CheckoffAdvice.Reset;
        if CheckoffAdvice.Find('+') then
          iEntryNo:=CheckoffAdvice."Entry No"+1;

          CheckoffAdvice.Init;
          CheckoffAdvice."Entry No":=iEntryNo;
          CheckoffAdvice."Account No.":=Loans."Loan Account";
          CheckoffAdvice."Product Type":=Loans."Loan Product Type";
          CheckoffAdvice."Loan No.":=Loans."Loan No.";
          if Memb.Get(Loans."Member No.") then
            CheckoffAdvice."ID No.":=Memb."ID No.";
          CheckoffAdvice."Member No.":=Loans."Member No.";
          CheckoffAdvice."Employer Code":=Loans."Employer Code";
          CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
          CheckoffAdvice.Names:=Loans."Member Name";

          //Different Mode of Payment***************
          PaymentMethods.Reset;
          PaymentMethods.SetRange(PaymentMethods."Loan No.",Loans."Loan No.");
          PaymentMethods.SetRange(PaymentMethods."Member No.",Loans."Member No.");
          PaymentMethods.SetRange(PaymentMethods."Payment Method",PaymentMethods."payment method"::Checkoff);
          if PaymentMethods.Find('-') then begin
            CheckoffAdvice."Amount On":=PaymentMethods.Amount;
            end else
              CheckoffAdvice."Amount On":=Loans.Repayment;
          CheckoffAdvice."Balance On":=Loans."Outstanding Balance"-LoanAmount;
          CheckoffAdvice."Advice Date":=Today;
          CheckoffAdvice."Payroll No":=Memb."Payroll/Staff No./Farm No.";
          CheckoffAdvice.Interest:=Loans."Loan Interest Repayment";
          if (Loans."Outstanding Balance"-LoanAmount)<=0 then
            CheckoffAdvice."Advice Type":=CheckoffAdvice."advice type"::Stoppage
          else
            CheckoffAdvice."Advice Type":=CheckoffAdvice."advice type"::Adjustment;
          CheckoffAdvice.Insert;
    end;
}
