#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532331 "Membership closure"
{
    DrillDownPageID = "Membership Closure List";
    LookupPageID = "Membership Closure List";

    fields
    {
        field(1;"No.";Code[10])
        {
        }
        field(2;"Member No.";Code[20])
        {
            TableRelation = Members;

            trigger OnValidate()
            begin
                if Members.Get("Member No.") then begin
                  "Member Name":=Members.Name;
                  "ID No.":=Members."ID No.";

                  "Global Dimension 1 Code":= Members."Global Dimension 1 Code";
                  "Global Dimension 2 Code":= Members."Global Dimension 2 Code";

                  "Application Date":=Today;
                  "Closure Type":="closure type"::" ";
                  "Close Account":="close account"::" ";
                  "Loans Option":="loans option"::" ";
                  "Total Interest":=0;
                  "Total Loan":=0;
                  TotalSaving:=0;
                  end;
                Validate("Close Account");
            end;
        }
        field(3;"Member Name";Text[50])
        {
        }
        field(4;"Closing Date";Date)
        {
        }
        field(5;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(6;Posted;Boolean)
        {
        }
        field(7;"Total Loan";Decimal)
        {
        }
        field(8;"Total Interest";Decimal)
        {
        }
        field(9;"Member Savings";Decimal)
        {
        }
        field(10;"No. Series";Code[10])
        {
        }
        field(11;"Closure Type";Option)
        {
            OptionCaption = ' ,Withdrawal - Normal,Withdrawal - Death';
            OptionMembers = " ","Withdrawal - Normal","Withdrawal - Death";

            trigger OnValidate()
            begin
                AccLine.Reset;
                AccLine.SetRange(AccLine."No.","No.");
                if AccLine.Find('-') then
                AccLine.DeleteAll;


                GenSetup.Get;

                if  "Close Account"="close account"::All then begin
                  SavingsAccounts.Reset;
                  SavingsAccounts.SetRange(SavingsAccounts."Member No.","Member No.");
                  if SavingsAccounts.Find('-') then begin
                    repeat
                      if SavingsAccounts."Loan Disbursement Account"=false then begin
                      if ProductFactory.Get(SavingsAccounts."Product Type") then begin
                        if ProductFactory."Product Class Type"=ProductFactory."product class type"::Savings then begin
                        SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                          if ProductFactory."Product Category"<>ProductFactory."product category"::"Share Capital" then begin
                            if ProductFactory."Product Category"<>ProductFactory."product category"::"Registration Fee" then begin
                            if ProductFactory."Product Category"<>ProductFactory."product category"::Benevolent then begin

                              AccLine.Init;
                              AccLine."No.":="No.";
                              AccLine."Account No.":=SavingsAccounts."No.";
                              AccLine.Name:=SavingsAccounts.Name;
                              AccLine."Product Type":=SavingsAccounts."Product Type";
                              AccLine.Balance:=SavingsAccounts."Balance (LCY)";
                              AccLine.Close:=true;
                              AccLine.Blocked:=SavingsAccounts.Blocked;
                              AccLine."Member No.":=SavingsAccounts."Member No.";
                              AccLine.Insert;

                                //CLosure Fee
                                //*Oketch AccountClosureFee:=ProdutFactory."Closure Fee";
                                AccountClosureFee:=0;
                                TransactionCharges.Reset;
                                TransactionCharges.SetRange(TransactionCharges."Transaction Type",ProductFactory."Closure Fee");
                                if TransactionCharges.Find('-') then begin
                                repeat
                                Amount[1]:=0;
                                if TransactionCharges."Charge Type"=TransactionCharges."charge type"::"% of Amount" then
                                Amount[1]:=("Member Savings"*TransactionCharges."Percentage of Amount")*0.01
                                else
                                Amount[1]:=TransactionCharges."Charge Amount";

                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                                TariffDetails.Reset;
                                TariffDetails.SetRange(TariffDetails.Code,TransactionCharges."Staggered Charge Code");
                                if TariffDetails.Find('-') then begin
                                repeat
                                if ("Member Savings" >= TariffDetails."Lower Limit") and
                                    ("Member Savings"<= TariffDetails."Upper Limit") then begin
                                if TariffDetails."Use Percentage" then
                                  Amount[1]:="Member Savings"*TariffDetails.Percentage*0.01
                                else
                                  Amount[1]:= TariffDetails."Charge Amount";
                                end;
                                until TariffDetails.Next =0;
                                end;
                                end;
                                Amount[2]+=Amount[1];
                                until TransactionCharges.Next = 0;
                                end;
                                AccountClosureFee:=Amount[2];
                                //*
                              TotalSaving:=TotalSaving+(SavingsAccounts."Balance (LCY)"-AccountClosureFee);
                              end else begin
                              AccLine.Init;
                              AccLine."No.":="No.";
                              AccLine."Account No.":=SavingsAccounts."No.";
                              AccLine.Name:=SavingsAccounts.Name;
                              AccLine."Product Type":=SavingsAccounts."Product Type";
                              AccLine.Balance:=SavingsAccounts."Balance (LCY)";
                              AccLine.Close:=true;
                              AccLine.Blocked:=SavingsAccounts.Blocked;
                              AccLine."Member No.":=SavingsAccounts."Member No.";
                              AccLine.Insert;

                              BBF:=BBF+(SavingsAccounts."Balance (LCY)"*(GenSetup."BBF Claim %"/100));

                              end;
                           end;
                           end;
                          end;
                         end;
                       end;
                    until SavingsAccounts.Next=0;
                  end;

                  "Member Savings":=TotalSaving*1;

                end else if "Close Account"="close account"::Specific then begin

                AccLine.Reset;
                AccLine.SetRange(AccLine."No.","No.");
                if AccLine.Find('-') then
                AccLine.DeleteAll;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.","Member No.");
                if SavingsAccounts.Find('-') then begin
                    repeat
                    if SavingsAccounts."Loan Disbursement Account"=false then begin
                      SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                    if ProductFactory.Get(SavingsAccounts."Product Type") then begin
                    if ProductFactory."Product Class Type"=ProductFactory."product class type"::Savings then begin
                      if ProductFactory."Product Category"<>ProductFactory."product category"::"Share Capital" then begin
                        if ProductFactory."Product Category"<>ProductFactory."product category"::"Registration Fee" then begin
                           if ProductFactory."Product Category"<>ProductFactory."product category"::Benevolent then begin

                              AccLine.Init;
                              AccLine."No.":="No.";
                              AccLine."Account No.":=SavingsAccounts."No.";
                              AccLine.Name:=SavingsAccounts.Name;
                              AccLine."Product Type":=SavingsAccounts."Product Type";
                              AccLine.Balance:=SavingsAccounts."Balance (LCY)";
                              AccLine."Member No.":=SavingsAccounts."Member No.";
                              AccLine.Blocked:=SavingsAccounts.Blocked;
                              //AccLine.Close:=TRUE;
                              AccLine.Insert;
                              TotalSaving:=TotalSaving+SavingsAccounts."Balance (LCY)";
                            end else begin
                              AccLine.Init;
                              AccLine."No.":="No.";
                              AccLine."Account No.":=SavingsAccounts."No.";
                              AccLine.Name:=SavingsAccounts.Name;
                              AccLine."Product Type":=SavingsAccounts."Product Type";
                              AccLine.Balance:=SavingsAccounts."Balance (LCY)";
                              AccLine.Close:=true;
                              AccLine.Blocked:=SavingsAccounts.Blocked;
                              AccLine."Member No.":=SavingsAccounts."Member No.";
                              AccLine.Insert;

                              BBF:=BBF+(SavingsAccounts."Balance (LCY)"*(GenSetup."BBF Claim %"/100));
                            end;
                        end;
                        end;
                        end;
                      end;
                    end;
                    until SavingsAccounts.Next=0;
                end;
                "Member Savings":=0;
                "Deposit Refundable":=0;


                end else begin

                "Member Savings":=0;
                "Deposit Refundable":=0;

                AccLine.Reset;
                AccLine.SetRange(AccLine."No.","No.");
                if AccLine.Find('-') then
                AccLine.DeleteAll;

                end;
                //MESSAGE('%1',LoanTotal);

                if "Closure Type"="closure type"::"Withdrawal - Death" then begin
                  "Deposit Refundable":="Member Savings";
                  "Benevolent Fund":=GenSetup."Funeral Amount";
                  end else begin
                  if ("Member Savings"-(LoanTotal+IntTotal))<0 then
                    "Deposit Refundable":=0
                    else
                    "Deposit Refundable":="Member Savings"-(LoanTotal+IntTotal+GenSetup."Withdrawal Fee");
                  "Benevolent Fund":=BBF;
                  end;
                Validate("Loans Option");
            end;
        }
        field(12;"Application Date";Date)
        {
        }
        field(13;"Deposit Refundable";Decimal)
        {
        }
        field(14;Remarks;Text[50])
        {
        }
        field(15;"Close Account";Option)
        {
            OptionCaption = ' ,All,Specific';
            OptionMembers = " ",All,Specific;

            trigger OnValidate()
            begin
                Validate("Closure Type");
            end;
        }
        field(16;"Loans Option";Option)
        {
            OptionCaption = ' ,Short Term,Long Term,All';
            OptionMembers = " ","Short Term","Long Term",All;

            trigger OnValidate()
            begin
                GenSetup.Get;
                if "Loans Option"="loans option"::"Long Term" then begin
                LoansG:=0;
                LoanGuarantors.Reset;
                LoanGuarantors.SetRange(LoanGuarantors."Member No","Member No.");
                if LoanGuarantors.Find('-') then begin
                
                    repeat
                        if Loans.Get(LoanGuarantors."Loan No") then begin
                            Loans.CalcFields(Loans."Outstanding Balance");
                            if Loans."Outstanding Balance" > 0 then begin
                                LoansG+=1;
                            end;
                        end;
                    until LoanGuarantors.Next = 0;
                    /*
                    IF LoansG>0 THEN
                       ERROR('Member is Guaranteeing %1 Active Loans',LoansG);*/
                end;
                  IntTotal:=0;
                  LoanTotal:=0;
                
                Loans.Reset;
                Loans.SetRange(Loans."Member No.","Member No.");
                Loans.SetRange(Loans.Posted,true);
                Loans.SetFilter(Loans."Outstanding Balance",'>0');
                Loans.SetRange(Loans."Loan Span",Loans."loan span"::"Long Term");
                if Loans.Find('-') then begin
                  repeat
                    Loans.CalcFields(Loans."Outstanding Balance",Loans."Outstanding Interest");
                    IntTotal:=IntTotal+Loans."Outstanding Interest";
                    LoanTotal:=LoanTotal+Loans."Outstanding Balance";
                    until Loans.Next=0;
                  end;
                  "Total Loan":=LoanTotal;
                  "Total Interest":=IntTotal;
                end else if "Loans Option"="loans option"::"Short Term" then begin
                  LoansG:=0;
                  LoanGuarantors.Reset;
                  LoanGuarantors.SetRange(LoanGuarantors."Member No","Member No.");
                  if LoanGuarantors.Find('-') then begin
                
                    repeat
                        if Loans.Get(LoanGuarantors."Loan No") then begin
                            Loans.CalcFields(Loans."Outstanding Balance");
                            if Loans."Outstanding Balance" > 0 then begin
                                LoansG+=1;
                            end;
                        end;
                    until LoanGuarantors.Next = 0;
                
                    /*IF LoansG>0 THEN
                       ERROR('Member is Guaranteeing %1 Active Loans',LoansG);*/
                  end;
                
                  //VALIDATE("Close Account");
                  IntTotal:=0;
                  LoanTotal:=0;
                
                  Loans.Reset;
                  Loans.SetRange(Loans."Member No.","Member No.");
                  Loans.SetRange(Loans.Posted,true);
                  Loans.SetRange(Loans."Loan Span",Loans."loan span"::"Short Term");
                  Loans.SetFilter(Loans."Outstanding Balance",'>0');
                  if Loans.Find('-') then begin
                  repeat
                  Loans.CalcFields(Loans."Outstanding Balance",Loans."Outstanding Interest");
                  IntTotal:=IntTotal+Loans."Outstanding Interest";
                  LoanTotal:=LoanTotal+Loans."Outstanding Balance";
                  until Loans.Next=0;
                  end;
                
                
                  "Total Loan":=LoanTotal;
                  "Total Interest":=IntTotal;
                
                  end else if "Loans Option"="loans option"::All then begin
                  LoansG:=0;
                  LoanGuarantors.Reset;
                  LoanGuarantors.SetRange(LoanGuarantors."Member No","Member No.");
                  if LoanGuarantors.Find('-') then begin
                
                      repeat
                          if Loans.Get(LoanGuarantors."Loan No") then begin
                              Loans.CalcFields(Loans."Outstanding Balance");
                              if Loans."Outstanding Balance" > 0 then begin
                                  LoansG+=1;
                              end;
                          end;
                      until LoanGuarantors.Next = 0;
                
                      /*IF LoansG>0 THEN
                         ERROR('Member is Guaranteeing %1 Active Loans',LoansG);*/
                    end;
                
                  //VALIDATE("Close Account");
                  IntTotal:=0;
                  LoanTotal:=0;
                
                  Loans.Reset;
                  Loans.SetRange(Loans."Member No.","Member No.");
                  Loans.SetRange(Loans.Posted,true);
                  Loans.SetFilter(Loans."Outstanding Balance",'>0');
                  if Loans.Find('-') then begin
                    repeat
                      Loans.CalcFields(Loans."Outstanding Balance",Loans."Outstanding Interest");
                      IntTotal:=IntTotal+Loans."Outstanding Interest";
                      LoanTotal:=LoanTotal+Loans."Outstanding Balance";
                    until Loans.Next=0;
                  end;
                  "Total Loan":=LoanTotal;
                  "Total Interest":=IntTotal;
                  end else begin
                  "Total Loan":=0;
                  "Total Interest":=0;
                  end;
                
                if "Closure Type"="closure type"::"Withdrawal - Death" then begin
                  "Deposit Refundable":="Member Savings"+GenSetup."Funeral Amount";
                  end else begin
                  if ("Member Savings"-(LoanTotal+IntTotal))<0 then
                    "Deposit Refundable":=0
                    else
                    "Deposit Refundable":="Member Savings"-(LoanTotal+IntTotal+GenSetup."Withdrawal Fee")
                  end;
                
                //VALIDATE("Closure Type");

            end;
        }
        field(17;"Entered By";Code[30])
        {
        }
        field(18;Transaction;Option)
        {
            OptionCaption = 'Member Withdrawal';
            OptionMembers = "Member Withdrawal";
        }
        field(19;"ID No.";Code[20])
        {
        }
        field(20;"Benevolent Fund";Decimal)
        {
        }
        field(21;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(22;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if Status<>Status::Open then
          Error(Txt0000);
    end;

    trigger OnInsert()
    begin
          NoSetup.Get();
          NoSetup.TestField(NoSetup."Member Closure Nos.");
          NoSeriesMgt.InitSeries(NoSetup."Member Closure Nos.",xRec."No. Series",0D,"No.","No. Series");

        //"Date Entered":=TODAY;
        "Entered By":=UserId;
    end;

    var
        NoSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Members: Record Members;
        AccLine: Record "Account Closure Line";
        SavingsAccounts: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        TotalSaving: Decimal;
        GenSetup: Record "General Set-Up";
        LoanTotal: Decimal;
        IntTotal: Decimal;
        Loans: Record Loans;
        LoansG: Decimal;
        LoanGuarantors: Record "Loan Guarantors and Security";
        Txt0000: label 'You cannot delete when status is not open';
        BBF: Decimal;
        AccountClosureFee: Decimal;
        Amount: array [2] of Integer;
        TransactionCharges: Record "Transaction Charges";
        TariffDetails: Record "Tiered Charges Lines";
}
