#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532061 "Post ATM Transactions"
{

    trigger OnRun()
    var
        Location: Text;
        ATMTrans: Record "ATM Transactions";
    begin
        ProcessTransactions();

        //ArchivedCode;
    end;

    var
        LedgerEntry: Record "Savings Ledger Entry";
        GenBatches: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        SavingsAccounts: Record "Savings Accounts";
        DocNo: Code[20];
        TieredCharges: Record "POS CommissionN";
        GeneralSetUp: Record "General Set-Up";
        SendNotification: Codeunit SendSms;
        PhoneNo: Text[50];
        smss: Record "M-SACCO SMS Messages";
        savingAcct: Record "Savings Accounts";
        Commision: Decimal;
        Sendsms: Codeunit SendSms;
        OptionSMS: Option "Membership Approval","Savings Approval","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Guarantors","Loan Posted","Loan defaulted","Salary Posted","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO;
        POSCommission: Decimal;
        JournalPosting: Codeunit "Journal Posting";
        OptionsAccounts: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        OptionTransactionTypes: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,ATM;
        TransDescription: Text[50];
        ExciseDuty: Decimal;
        BankingUserTemplate: Record "Banking User Template";
        SaccoCommission: Decimal;


    procedure ProcessTransactions() TransactionsPostedCount: Integer
    var
        Template: Text;
        BatchName: Text;
        BankCharge: Decimal;
        SaccoCharge: Decimal;
        BankExciseDuty: Decimal;
        SaccoExciseDuty: Decimal;
        TotalTransactionCharges: Decimal;
        TransactionSource: Option ATM,POS;
        TransactionLocation: Text[50];
        Counter: Integer;
        SkipTransaction: Boolean;
        Dimension1: Text;
        Dimension2: Text;
        ATMTrans: Record "ATM Transactions";
        SettlementAccount: Text;
        SaccoChargesAccount: Text;
        BankChargesAccount: Text;
        Location: Text;
        CurrBalance: Decimal;
    begin
        Clear(Counter);
        
        GeneralSetUp.Get;
        
        TransactionsPostedCount:=0;
        
        SetupPostingBatch(BatchName,Template);
        
        ATMTrans.Reset;
        ATMTrans.SetRange(ATMTrans.Posted,false);
        ATMTrans.SetCurrentkey(ATMTrans."Trace ID");
        ATMTrans.SetAscending(ATMTrans."Trace ID",true);
        //ATMTrans.SETRANGE("Trace ID",'627820');
        //ATMTrans.SETFILTER(Amount,'<>%1',0);
        ATMTrans.SetRange(ATMTrans.Source,ATMTrans.Source::ATM);
        if ATMTrans.FindFirst then repeat
        
          if Counter>50 then exit;
        
          SkipTransaction:=false;
        
          //SKIP: DOUBLE POSTING
          LedgerEntry.Reset;
          LedgerEntry.SetFilter(Reversed,'=%1',false);
          LedgerEntry.SetFilter("Customer No.",ATMTrans."Account No");
          LedgerEntry.SetRange("Document No.",ATMTrans."Reference No");
          if LedgerEntry.FindFirst then begin
            ATMTrans."Error Message":='Double Posting';
            ATMTrans.Posted:=true;
            ATMTrans.Modify;
            SkipTransaction:=true
          end;
        
          //SKIP: INVALID ACCOUNT NUMBERS
          if not SavingsAccounts.Get(ATMTrans."Account No") then begin
            if GuiAllowed then Message('Account No. %1 not found.',ATMTrans."Account No");
            ATMTrans."Error Message":=StrSubstNo('Account No. %1 not found.',ATMTrans."Account No");
            ATMTrans.Modify;
            SkipTransaction:=true;
          end;
        
          //CALCULATE CHARGES
          CalculateCharges(ATMTrans,BankCharge,BankExciseDuty,SaccoCharge,SaccoExciseDuty,TotalTransactionCharges,TransactionSource,Location);
        
          //SKIP: OVERDRAWALS
          CurrBalance:=GetAccountBalance(ATMTrans."Account No");
          if ATMTrans.Amount>0 then if AccountWillOverdraw(ATMTrans."Trace ID",CurrBalance,(ATMTrans.Amount+TotalTransactionCharges)) then begin
            if GuiAllowed then Message('Will Overdraw Account. BAL[%1]\CHARGES: [%2]',CurrBalance,TotalTransactionCharges);
            ATMTrans."Error Message":=StrSubstNo('Will Overdraw Account. BAL[%1], CHARGES: [%2]',CurrBalance,TotalTransactionCharges);
            ATMTrans.Modify;
            SkipTransaction:=true;
          end;
        
          if not SkipTransaction then begin
        
            Dimension1:=SavingsAccounts."Global Dimension 1 Code";
            Dimension2:=SavingsAccounts."Global Dimension 2 Code";
        
            if ATMTrans."Transaction Description"='' then ATMTrans."Transaction Description":='ATM Cash W/D';
        
            FetchCommissionAccounts(Format(TransactionSource),SettlementAccount,SaccoChargesAccount,BankChargesAccount);
        
            /*IF GUIALLOWED THEN MESSAGE('DR SAVINGS: %1\CR BANK: -%1\DR TOTAL CHARGES: %2\CR BANK COMM: -%3\CR SACCO COMM: -%4',ATMTrans.Amount,
            TotalTransactionCharges,(BankCharge+BankExciseDuty),SaccoCharge+SaccoExciseDuty);*/
        
            DocNo:=ATMTrans."Reference No";
        
            LineNo:=LineNo+10000;
            TransDescription:=CopyStr(ATMTrans."Transaction Description",1,50);
        
            //POST [DR]: TRANSACTION AMOUNT FROM SAVINGS.
            if ATMTrans.Amount<> 0 then JournalPosting.PostJournal(Template,BatchName,LineNo,Optionsaccounts::Savings,DocNo,TransDescription,
            ATMTrans.Amount,ATMTrans."Account No",ATMTrans."Transaction Date",Optionsaccounts::"G/L Account",'',
            CopyStr(ATMTrans."Account No",1,50),Dimension1,Dimension2,0,'','','',0,'',0);
        
            LineNo:=LineNo+10000;
            TransDescription:=CopyStr(SavingsAccounts.Name,1,50);
        
            //POST [CR]: TRANSACTION AMOUNT TO BANK [SETTLEMENT ACCOUNT].
            if ATMTrans.Amount<> 0 then JournalPosting.PostJournal(Template,BatchName,LineNo,Optionsaccounts::"Bank Account",DocNo,TransDescription,
            ATMTrans.Amount*-1,SettlementAccount,ATMTrans."Transaction Date",Optionsaccounts::"G/L Account",'',CopyStr(ATMTrans."Account No",1,50),
            Dimension1,Dimension2,0,'','','',0,'',0);
        
            LineNo:=LineNo+10000;
            TransDescription:=CopyStr(ATMTrans.Description + ' Charge',1,50);
        
            //POST [DR]: TRANSACTION CHARGES FROM SAVINGS.
            if TotalTransactionCharges <> 0 then JournalPosting.PostJournal(Template,BatchName,LineNo,Optionsaccounts::Savings,DocNo,TransDescription,
            TotalTransactionCharges,ATMTrans."Account No",ATMTrans."Transaction Date",Optionsaccounts::"G/L Account",'',
            CopyStr(ATMTrans."Account No",1,50),Dimension1,Dimension2,0,'','','',0,'',0);
        
            LineNo:=LineNo+10000;
            TransDescription:=CopyStr(ATMTrans.Description + ' Comm',1,50);
        
            //POST [CR]: BANK CHARGES.
            if BankCharge <> 0 then JournalPosting.PostJournal(Template,BatchName,LineNo,Optionsaccounts::"Bank Account",DocNo,TransDescription,
            (BankCharge+BankExciseDuty)*-1,BankChargesAccount,ATMTrans."Transaction Date",Optionsaccounts::"G/L Account",'',
            CopyStr(ATMTrans."Account No",1,50),Dimension1,Dimension2,0,'','','',0,'',0);
        
            LineNo:=LineNo+10000;
            TransDescription:=CopyStr(ATMTrans.Description + ' Comm',1,50);
        
            //POST [CR]: SACCO COMMISSION (CHARGES).
            if SaccoCharge <> 0 then JournalPosting.PostJournal(Template,BatchName,LineNo,Optionsaccounts::"G/L Account",DocNo,
            TransDescription,SaccoCharge*-1,SaccoChargesAccount,ATMTrans."Transaction Date",Optionsaccounts::"G/L Account",'',
            CopyStr(ATMTrans."Account No",1,50),Dimension1,Dimension2,0,'','','',0,'',0);
        
            LineNo:=LineNo+10000;
            TransDescription:='Excise Duty';
            if ATMTrans.Reversed then TransDescription:='Excise Duty-Reversal';
        
            //POST [CR]: SACCO COMMISSION (EXCISE DUTY).
            if SaccoExciseDuty <> 0 then JournalPosting.PostJournal(Template,BatchName,LineNo,Optionsaccounts::Vendor,DocNo,TransDescription,
            SaccoExciseDuty*-1,GeneralSetUp."excise duty vendor No 20%",ATMTrans."Transaction Date",Optionsaccounts::"G/L Account",'',
            CopyStr(ATMTrans."Account No",1,50),Dimension1,Dimension2,0,'','','',0,'',0);
            /*LineNo:=LineNo+10000;
            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::Vendor,DocNo,TransDescription,
            SaccoExciseDuty,GeneralSetUp."excise duty vendor No 20%",ATMTrans."Transaction Date",OptionsAccounts::"G/L Account",'',
            COPYSTR(ATMTrans."Account No",1,50),Dimension1,Dimension2,0,'','','',0,'',0);*/
        
            JournalPosting.LinesCompletePosting(Template,BatchName);
            ATMTrans.Posted:=true;
            ATMTrans.Modify;
            Commit;
        
            TransactionsPostedCount:=TransactionsPostedCount+1;
        
            //Send SMS
            PhoneNo:=SavingsAccounts."Mobile Phone No";
            if PhoneNo='' then PhoneNo:=SavingsAccounts."Transactional Mobile No";
            if not ATMTrans.Reversed then if PhoneNo<>'' then Sendsms.SendSms(Optionsms::MSACCO,PhoneNo
            ,'Dear '+ SavingsAccounts.Name + ', you have done ' + ATMTrans.Description  +
            ' of ksh ' + Format(ATMTrans.Amount)+ ' from ATM terminal '+Location+
            ' on ' + Format(ATMTrans."Transaction Date") +
            ' at ' + Format(ATMTrans."Transaction Time")
            ,DocNo, SavingsAccounts."No.",true);
        
            Counter+=1;
        
          end;
        
        until ATMTrans.Next = 0;

    end;

    local procedure CalculateCharges(Transaction: Record "ATM Transactions";var BankCommision: Decimal;var BankExciseDuty: Decimal;var SaccoCommission: Decimal;var SaccoExciseDuty: Decimal;var TotalCharged: Decimal;var ChargesSource: Option ATM,POS;var TransactionLocation: Text)
    var
        TransactionTypeAmount: Decimal;
        TransactionTypeCode: Integer;
        OriginalTransaction: Record "ATM Transactions";
        ExciseDutyRate: Decimal;
        AtmCharges: Record "ATM Charges";
    begin
        BankCommision:=0;
        BankExciseDuty:=0;

        SaccoCommission:=0;
        SaccoExciseDuty:=0;

        TotalCharged:=0;
        ExciseDutyRate:=0;

        begin

          GeneralSetUp.Get;
          Clear(TransactionTypeCode);

          TransactionLocation:=Transaction."Withdrawal Location";
          TransactionTypeCode:=Transaction."Transaction Type Charges";

          if Transaction.Reversed then begin
            OriginalTransaction.Reset;
            OriginalTransaction.SetRange(Posted,false);
            OriginalTransaction.SetRange(Reversed,false);
            OriginalTransaction.SetRange("Account No",Transaction."Account No");
            OriginalTransaction.SetRange("Trace ID",Transaction."Reversal Trace ID");
            if OriginalTransaction.FindFirst then begin
              TransactionLocation:=OriginalTransaction."Withdrawal Location";
              TransactionTypeCode:=OriginalTransaction."Transaction Type Charges";
            end;
          end;

          if AtmCharges.Get(TransactionTypeCode) then begin
            ChargesSource:=AtmCharges.Source;
            BankCommision:=AtmCharges."Bank Amount";
            SaccoCommission:=AtmCharges."Sacco Amount";
          end;

          if (Transaction."Transaction Type Charges" = Transaction."transaction type charges"::"POS - Cash Withdrawal") then begin

            TransactionTypeAmount:=Transaction.Amount;
            if Transaction.Reversed then TransactionTypeAmount*=-1;

            TieredCharges.Reset;
            TieredCharges.SetFilter(TieredCharges."Lower Limit",'<=%1',TransactionTypeAmount);
            TieredCharges.SetFilter(TieredCharges."Upper Limit",'>=%1',TransactionTypeAmount);
            if TieredCharges.FindFirst then begin
              SaccoCommission:=TieredCharges."Sacco Charge";
              BankCommision:=TieredCharges."Charge Amount";
            end;

          end;

          ExciseDutyRate:=(GeneralSetUp."Excise Duty (%) on mobile"/100);
          TransactionLocation:=DelChr(TransactionLocation,'=',' ');

          BankExciseDuty:=ROUND(BankCommision*ExciseDutyRate,0.01,'=');
          SaccoExciseDuty:=ROUND(SaccoCommission*ExciseDutyRate,0.01,'=');

          //IF BankExciseDuty>0 THEN SaccoExciseDuty:=0;

          TotalCharged:=BankCommision+BankExciseDuty+SaccoCommission+SaccoExciseDuty;

          if (Transaction."Transaction Type Charges"=Transaction."transaction type charges"::"POS - Cash Withdrawal") then begin
            SaccoExciseDuty:=0;
            BankCommision-=SaccoCommission;
            TotalCharged:=BankCommision+BankExciseDuty+SaccoCommission;
          end;

        end;
    end;

    local procedure FetchCommissionAccounts(TransactionSource: Text;var SettlementAccount: Text;var SaccoChargesAccount: Text;var BankChargesAccount: Text)
    begin
        GeneralSetUp.Get;

        if TransactionSource='ATM' then begin
          BankChargesAccount:=GeneralSetUp."Atm Bank Comm. Account";
          SaccoChargesAccount:=GeneralSetUp."Atm Sacco Comm. Account";
          SettlementAccount:=GeneralSetUp."Atm Settlement Account";
        end;

        if TransactionSource='POS' then begin
          BankChargesAccount:=GeneralSetUp."Pos Bank Comm. Account";
          SaccoChargesAccount:=GeneralSetUp."Pos Sacco Comm. Account";
          SettlementAccount:=GeneralSetUp."Pos Settlement Account";
        end;
    end;

    local procedure AccountEntry(LineNumber: Integer;AccountNumber: Text[50];Amount: Decimal;TransDescription: Text[200];DocumentNumber: Text[50];AccType: Option;ExternalDocNo: Text[200];PostingDate: Date)
    begin

          GenJournalLine.Init;
          GenJournalLine."Journal Template Name":='CASHRCPT';//CASHRCPTLedgerSetup."ATM Journal Template Name";
          GenJournalLine."Journal Batch Name":='ATMTRANS';//CASHRCPTLedgerSetup."ATM Journal Batch Name";
          GenJournalLine."Line No.":=LineNumber;
          GenJournalLine."Account Type":=AccType;
          GenJournalLine."Account No.":= AccountNumber;
          GenJournalLine.Validate(GenJournalLine."Account No.");
          GenJournalLine."Document No.":=DocumentNumber;
          GenJournalLine."Posting Date":=PostingDate;
          GenJournalLine."External Document No.":=ExternalDocNo;
          GenJournalLine.Description:=TransDescription;
          GenJournalLine.Amount:=Amount;
          GenJournalLine.Validate(GenJournalLine.Amount);
          if GenJournalLine.Amount<>0 then
          GenJournalLine.Insert;
    end;


    procedure GetAccountBalance(Account: Text[30]) AccountBal: Decimal
    var
        SaccoAccount: Record "Savings Accounts";
        SaccoAccountProduct: Record "Product Factory";
        MinimumAccountBalance: Decimal;
    begin
        if SaccoAccount.Get(Account) then begin
          SaccoAccountProduct.Get(SaccoAccount."Product Type");
          MinimumAccountBalance:=SaccoAccountProduct."Minimum Balance";
          SaccoAccount.CalcFields("Balance (LCY)","Uncleared Cheques","Authorised Over Draft","Balance (LCY)","ATM Transactions");
          AccountBal:=(SaccoAccount."Balance (LCY)"+SaccoAccount."Authorised Over Draft") - (MinimumAccountBalance+SaccoAccount."Uncleared Cheques"+SaccoAccount."ATM Transactions");
        end;
    end;

    local procedure SetupPostingBatch(var BatchName: Text;var TemplateName: Text)
    var
        DefaultTemplate: label 'CASHRCPT';
        DefaultBatch: label 'ATMTRANS';
    begin
        BatchName:=DefaultBatch;
        TemplateName:=DefaultTemplate;

        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Batch Name",BatchName);
        GenJournalLine.SetRange("Journal Template Name",TemplateName);
        if GenJournalLine.FindFirst then GenJournalLine.DeleteAll;

        GenBatches.Reset;
        GenBatches.SetRange("Journal Template Name",TemplateName);
        GenBatches.SetRange(GenBatches.Name,BatchName);
        if not GenBatches.FindFirst then begin

          GenBatches.Init;
          GenBatches.Name:=BatchName;
          GenBatches."Journal Template Name":=TemplateName;
          GenBatches.Description:='ATM Transactions';
          GenBatches.Validate(GenBatches."Journal Template Name");
          GenBatches.Validate(GenBatches.Name);
          GenBatches.Insert;

        end;
    end;

    local procedure ArchivedCode()
    begin
        //CODEUNIT.RUN(52018603)

        //  GenJournalLine.RESET;
        //  GenJournalLine.SETRANGE("Journal Template Name",'CASHRCPT');
        //  GenJournalLine.SETRANGE("Journal Batch Name",'ATMTRANS');
        //  GenJournalLine.DELETEALL;
        //
        //
        //  GenBatches.RESET;
        //  GenBatches.SETRANGE(GenBatches."Journal Template Name",'CASHRCPT');
        //  GenBatches.SETRANGE(GenBatches.Name,'ATMTRANS');
        //  IF GenBatches.FIND('-') = FALSE THEN BEGIN
        //    GenBatches.INIT;
        //    GenBatches."Journal Template Name":='CASHRCPT';
        //    GenBatches.Name:='ATMTRANS';
        //    GenBatches.Description:='ATM Transactions';
        //    GenBatches.VALIDATE(GenBatches."Journal Template Name");
        //    GenBatches.VALIDATE(GenBatches.Name);
        //    GenBatches.INSERT;
        //  END;
        //  JTemplate:='CASHRCPT';
        //  JBatch:='ATMTRANS';
        //  GeneralSetUp.GET;
        //
        //  i:= 0;
        //  ATMTrans.RESET;
        //  ATMTrans.SETRANGE(ATMTrans.Posted,FALSE);
        //  ATMTrans.SETCURRENTKEY(ATMTrans."Trace ID");
        //  ATMTrans.SETASCENDING(ATMTrans."Trace ID",TRUE);
        //  ATMTrans.SETRANGE(ATMTrans.Source,ATMTrans.Source::ATM);
        //  ATMTrans.SETRANGE("Trace ID",'239454');
        //  IF ATMTrans.FIND('-') THEN  BEGIN
        //    REPEAT
        //
        //      IF SavingsAccounts.GET(ATMTrans."Account No") THEN ATMCharges:=0;
        //
        //      BankCharges:=0;
        //      Commision :=0;
        //      POSCommission :=0;
        //      SaccoCommission :=0;
        //      ExciseDuty:=0;
        //
        //      bankComm:=0;
        //      saccoComm:=0;
        //      bankCommExciseDuty:=0;
        //      saccoCommExciseDuty:=0;
        //
        //      GLAcc:='';
        //      BankAcc:='';
        //      BankChargecode:='';
        //
        //      TransDescription:='';
        //      DocNo:=ATMTrans."Reference No";
        //
        //      //MESSAGE(DocNo);
        //      //{
        //      // prevent double posting
        // //      Venderdetails.RESET;
        // //      Venderdetails.SETRANGE(Venderdetails."Document No.",ATMTrans."Reference No");
        // //      Venderdetails.SETFILTER(Venderdetails.WReversed,'=%1',FALSE);
        // //      IF Venderdetails.FIND('-') THEN
        // //      BEGIN
        // //        ATMTrans.Posted:=TRUE;
        // //        ATMTrans."Customer Names"='Double Posting';
        // //        ATMTrans.MODIFY;
        // //        COMMIT;
        // //        EXIT;
        // //      END;
        //      // Prevent Double Posting
        //      //}
        //      IF ATMTrans.Reversed=TRUE THEN BEGIN
        //
        // //          TotalCharges:=ATMCharge."Total Amount";
        // //          SaccoCharges:=ATMCharge."Sacco Amount";
        // //          BankCharges:=TotalCharges-SaccoCharges;
        // //
        // //          ExciseDutySacco:=(1.0/11.0)*SaccoCharges;
        // //          ExciseDutyBank:=(1.0/11.0)*BankCharges;
        //
        //        OriginalTransaction.RESET;
        //        OriginalTransaction.SETRANGE(OriginalTransaction."Account No",ATMTrans."Account No");
        //        OriginalTransaction.SETRANGE(OriginalTransaction.Reversed,FALSE);
        //        OriginalTransaction.SETRANGE(OriginalTransaction."Trace ID",ATMTrans."Reversal Trace ID");
        //        IF OriginalTransaction.FIND('-') THEN BEGIN
        //          IF ATMCharge.GET(OriginalTransaction."Transaction Type Charges") THEN BEGIN
        //
        //            ATMCharges:=-(ATMCharge."Total Amount");
        //            SaccoCommission:= -(ATMCharge."Sacco Amount");
        //            BankCharges:=-(ATMCharges-(SaccoCommission+(SaccoCommission*-1)));
        //            //ExciseDuty:=-((1.0/11.0)*SaccoCommission); //-(ATMCharge."Sacco Amount"*0.1);
        //
        //          END;
        //        END;
        //      END ELSE BEGIN
        //        IF ATMCharge.GET(ATMTrans."Transaction Type Charges") THEN BEGIN
        //
        //          ATMCharges:=ATMCharge."Total Amount";
        //          SaccoCommission:=ATMCharge."Sacco Amount";
        //          BankCharges:=ATMCharges-(SaccoCommission+(SaccoCommission*-1));
        //          //ExciseDuty:=((1.0/11.0)*SaccoCommission); //(ATMCharge."Sacco Amount"*0.1);
        //
        //        END;
        //      END;
        //        IF (OriginalTransaction."Transaction Type Charges" = OriginalTransaction."Transaction Type Charges"::"TieredCharges-cash Withdrawal") THEN BEGIN
        //          IF ATMTrans.Reversed= FALSE THEN BEGIN
        //            TieredCharges.RESET;
        //            TieredCharges.SETFILTER(TieredCharges."Lower Limit",'<=%1',ATMTrans.Amount) ;
        //            TieredCharges.SETFILTER(TieredCharges."Upper Limit",'>=%1',ATMTrans.Amount) ;
        //            IF TieredCharges.FINDFIRST THEN BEGIN
        //              ATMCharges:=TieredCharges."Charge Amount" + (0.1*TieredCharges."Charge Amount");
        //              BankCharges:=TieredCharges."Charge Amount" + (0.1*TieredCharges."Charge Amount");
        //            END;
        //          END ELSE BEGIN
        //            TieredCharges.RESET;
        //            TieredCharges.SETFILTER(TieredCharges."Lower Limit",'<=%1',ATMTrans.Amount*-1) ;
        //            TieredCharges.SETFILTER(TieredCharges."Upper Limit",'>=%1',ATMTrans.Amount*-1) ;
        //            IF TieredCharges.FINDFIRST THEN BEGIN
        //              ATMCharges:=-TieredCharges."Charge Amount" - (0.1*TieredCharges."Charge Amount");
        //              BankCharges:=-TieredCharges."Charge Amount" - (0.1*TieredCharges."Charge Amount");
        //            END;
        //          END;
        //        END;
        //
        //        IF ATMCharge.Source=ATMCharge.Source::ATM THEN BEGIN
        //          GLAcc:='77-230-00002';          // atm - commissions
        //          BankAcc:='55-211-00041';        // atm - settlement account
        //          BankChargecode:='55-211-00041'; // atm - co-op commissions
        //        END ELSE BEGIN
        //          GLAcc:='77-230-00004';          // pos - commissions
        //          BankAcc:='55-211-00046';        // pos - settlement account
        //          BankChargecode:='55-211-00046'; // pos - co-op commssions
        //        END;
        //
        //        IF Acct.GET(ATMTrans."Account No") THEN BEGIN
        //          LineNo:=LineNo+10000;
        //          IF ATMTrans."Transaction Description"='' THEN
        //            TransDescription:='ATM Cash W/D'
        //          ELSE
        //            TransDescription:=ATMTrans."Transaction Description";
        //
        //          IF ATMTrans.Amount<> 0 THEN
        //            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::Savings,DocNo,PADSTR(TransDescription,50), ATMTrans.Amount
        //              ,ATMTrans."Account No",TODAY,OptionsAccounts::"G/L Account",'',COPYSTR(ATMTrans."Account No",1,50)
        //              ,Dimension1,Dimension2,0,'','','',0,'',0);
        //
        //          LineNo:=LineNo+10000;
        //          IF ATMTrans.Amount<> 0 THEN
        //              JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::"G/L Account",DocNo,PADSTR(Acct.Name,50), ATMTrans.Amount*-1
        //                ,BankAcc,TODAY,OptionsAccounts::"G/L Account",'',COPYSTR(ATMTrans."Account No",1,50)
        //                ,Dimension1,Dimension2,0,'','','',0,'',0);
        // //            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::"Bank Account",DocNo,PADSTR(Acct.Name,50), ATMTrans.Amount*-1
        // //              ,BankAcc,TODAY,OptionsAccounts::"G/L Account",'',COPYSTR(ATMTrans."Account No",1,50)
        // //              ,Dimension1,Dimension2,0,'','','',0,'',0);
        //
        //          LineNo:=LineNo+10000;
        //          IF ATMCharges <> 0 THEN
        //            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::Savings,DocNo,PADSTR(ATMTrans.Description  + ' Charge',50), ATMCharges
        //              ,ATMTrans."Account No",TODAY,OptionsAccounts::"G/L Account",'',COPYSTR(ATMTrans."Account No",1,50)
        //              ,Dimension1,Dimension2,0,'','','',0,'',0);
        //
        //          LineNo:=LineNo+10000;
        //          IF BankCharges <> 0 THEN
        //            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::"G/L Account",DocNo,PADSTR(ATMTrans.Description + ' Comm' ,50), -1*BankCharges
        //              ,BankChargecode,TODAY,OptionsAccounts::"G/L Account",'',COPYSTR(ATMTrans."Account No",1,50)
        //              ,Dimension1,Dimension2,0,'','','',0,'',0);
        // //            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::"Bank Account",DocNo,PADSTR(ATMTrans.Description + ' Comm' ,50), -1*BankCharges
        // //              ,BankChargecode,TODAY,OptionsAccounts::"G/L Account",'',COPYSTR(ATMTrans."Account No",1,50)
        // //              ,Dimension1,Dimension2,0,'','','',0,'',0);
        //
        //          LineNo:=LineNo+10000;
        //          IF SaccoCommission <> 0 THEN
        //            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::"G/L Account",DocNo,PADSTR(ATMTrans.Description + 'Charge',50),-1*(SaccoCommission)
        //              ,GLAcc,TODAY,OptionsAccounts::"G/L Account",'',COPYSTR(ATMTrans."Account No",1,50)
        //              , Dimension1,Dimension2,0,'','','',0,'',0);
        //
        //          LineNo:=LineNo+10000;
        //          IF (ATMTrans."Transaction Type Charges" = ATMTrans."Transaction Type Charges"::"Cash Withdrawal - Coop ATM")
        //            OR (ATMTrans."Transaction Type Charges" = ATMTrans."Transaction Type Charges"::"Cash Withdrawal - VISA ATM")
        //            OR (OriginalTransaction."Transaction Type Charges" = OriginalTransaction."Transaction Type Charges"::"Cash Withdrawal - Coop ATM")
        //            OR (OriginalTransaction."Transaction Type Charges" = OriginalTransaction."Transaction Type Charges"::"Cash Withdrawal - VISA ATM")
        //          THEN BEGIN
        //            IF ATMTrans.Reversed=FALSE THEN
        //              ExciseDuty:=-(ATMCharge."Sacco Amount" * 0.1)
        //            ELSE
        //              ExciseDuty:=(ATMCharge."Sacco Amount" * 0.1);
        //          END ELSE BEGIN
        //            ExciseDuty:=0;
        //          END;
        //
        //          IF ATMTrans.Reversed=TRUE THEN
        //            TransDescription:='Excise Duty-Reversal'
        //          ELSE
        //            TransDescription:='Excise Duty';
        //
        //          IF ExciseDuty <> 0 THEN
        //            JournalPosting.PostJournal(Template,BatchName,LineNo,OptionsAccounts::"G/L Account",DocNo,TransDescription,ExciseDuty
        //              ,GeneralSetUp."Excise Duty G/L",TODAY,OptionsAccounts::"G/L Account",'',ATMTrans."Account No"
        //              ,Dimension1,Dimension2,0,'','','',0,'',0);
        //
        //          PhoneNo:='';
        //          IF Acct."Phone No."<>'' THEN  BEGIN
        //            PhoneNo:=Acct."Phone No.";
        //          END ELSE IF  Acct."Mobile Phone No" <> '' THEN BEGIN
        //           PhoneNo:=Acct."Mobile Phone No";
        //          END ELSE IF Acct."Mobile Phone No" <> '' THEN BEGIN
        //           PhoneNo:=Acct."Mobile Phone No";
        //          END;
        //
        //          {
        //          JournalPosting.LinesCompletePosting(Template,BatchName);
        //          ATMTrans.Posted:=TRUE;
        //          ATMTrans.MODIFY;
        //          COMMIT;
        //          }
        //
        //          IF ATMTrans.Reversed=TRUE THEN
        //            Location:=DELCHR(OriginalTransaction."Withdrawal Location",'=',' ')
        //          ELSE
        //            Location:=DELCHR(ATMTrans."Withdrawal Location",'=',' ');
        //
        //          {
        //          //Send SMS
        //          IF ATMTrans.Reversed=FALSE THEN
        //            Sendsms.SendSms(OptionSMS::MSACCO,Acct."Mobile Phone No"
        //              ,'Dear '+ Acct.Name + ', you have done ' + ATMTrans.Description  +
        //              ' of ksh ' + FORMAT(ATMTrans.Amount)+ ' from ATM terminal '+Location+
        //              ' on ' + FORMAT(ATMTrans."Posting Date") +
        //              ' at ' + FORMAT(ATMTrans."Transaction Time") ,'', Acct."No.",FALSE);//  .Account Balance Ksh ' +  FORMAT(GetAccountBalance(ATMTrans."Account No")),'', Acct."No.",FALSE);
        //          }
        //
        //        END ELSE BEGIN
        //          ERROR('%1','Account No. %1 not found.',ATMTrans."Account No");
        //        END;
        //
        //        i:=i+1;
        //        IF i >= 100 THEN
        //          EXIT;
        //
        //      UNTIL ATMTrans.NEXT = 0;
        //    END;
    end;

    local procedure AccountWillOverdraw(CurrentEntryNo: Text;var MemberAccountBalance: Decimal;TotalTransactionAmount: Decimal): Boolean
    var
        WitholdedTransaction: Record "ATM Transactions";
        ReservedAmount: Decimal;
        TotalBalance: Decimal;
    begin
        WitholdedTransaction.Reset;
        WitholdedTransaction.SetRange("Trace ID",CurrentEntryNo);
        WitholdedTransaction.SetRange(WitholdedTransaction.Posted,false);
        if WitholdedTransaction.FindFirst then ReservedAmount:=WitholdedTransaction.Amount;

        TotalBalance:=(MemberAccountBalance+ReservedAmount);
        MemberAccountBalance:=TotalBalance;

        exit(TotalBalance<TotalTransactionAmount);
    end;
}
