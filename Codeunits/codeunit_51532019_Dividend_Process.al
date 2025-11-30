#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532019 "Dividend Process"
{

    trigger OnRun()
    begin
        //**generateDivdends();
    end;

    var
        Text002: label 'Generating Dividend: #1#########\';
        Text003: label 'Member Name: #2#############\';
        DividendProgression: Record "Dividend Progression";
        DividendSetUp: Record "Dividend SetUp";
        StartDate: Date;
        EndDate: Date;
        DateFilter: Text;
        ProductFactory: Record "Product Factory";
        SavingsAccounts: Record "Savings Accounts";
        DivPayMode: Code[20];
        DividendInstructions: Record "Dividend Instructions - Member";
        Text004: label 'Div-';
        Loans: Record Loans;
        YearDateFilter: Text;
        GrossAmount: Decimal;
        DividendInstructionsReco: Decimal;
        blockstatus: Option " ",Credit,Debit,All;
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        amountcontributed: Decimal;
        DIVARREAS: Decimal;
        Blockedacc: Record "Savings Accounts";


    procedure getDividendRate(DividendsSimulationHeader: Record "Dividend Simulation Header")
    var
        DividendAccount: Code[20];
        DividendCalculationBuffer: Record "Dividend Simulation Lines";
    begin
        // DividendCalculationBuffer.RESET;
        // DividendCalculationBuffer.SETRANGE(DividendCalculationBuffer."Document No.",DividendsSimulationHeader."No.");
        // IF DividendCalculationBuffer.FINDSET THEN
        // DividendCalculationBuffer.DELETEALL;
        //
        // getDividendSetup;
        //
        // getSavingsContribution(StartDate,EndDate,DividendsSimulationHeader."G/L Account",12,'1',
        //                       DividendsSimulationHeader."Product Type",DividendsSimulationHeader."No.");

        DividendCalculationBuffer.Reset;
        DividendCalculationBuffer.SetRange(DividendCalculationBuffer."Document No.", DividendsSimulationHeader."No.");
        if DividendCalculationBuffer.FindSet then
            DividendCalculationBuffer.DeleteAll;

        getDividendSetup;

        getSavingsContribution(StartDate, EndDate, DividendsSimulationHeader."G/L Account", 12, '1',
                               DividendsSimulationHeader."Product Type", DividendsSimulationHeader."No.");
    end;


    procedure getSavingsContribution(StartDate: Date; EndDate: Date; DividendAccount: Code[20]; CalculationPeriod: Integer; SimulationNo: Code[20]; ProductType: Code[10]; DocumentNo: Code[10])
    var
        GLAccount: Record "G/L Account";
        DividendCalculationBuffer: Record "Dividend Simulation Lines";
        i: Integer;
        LineNo: Integer;
        x: Integer;
    begin
        /*getDividendSetup;
        
        x:=CalculationPeriod;
        FOR i := 1 TO CalculationPeriod DO BEGIN
          GLAccount.RESET;LineNo+=1;
          IF i = 1 THEN BEGIN
            EndDate:= CALCDATE('CM',StartDate);
            GLAccount.SETRANGE(GLAccount."Date Filter",0D,EndDate);
          END ELSE
              GLAccount.SETRANGE(GLAccount."Date Filter",StartDate,EndDate);
          GLAccount.SETRANGE(GLAccount."No.",DividendAccount);
          IF GLAccount.FINDFIRST THEN
            GLAccount.CALCFIELDS(GLAccount."Net Change");
        
          WITH DividendCalculationBuffer DO BEGIN
           INIT;
           "No." := SimulationNo;
           "Entry No":=LineNo;
           "G/L Account":=DividendAccount;
           "Start Date":=StartDate;
           "End Date":=EndDate;
           Amount:=ABS(GLAccount."Net Change");
           "Weighted Amount":=Amount*(x/CalculationPeriod);
           "Product Type":=ProductType;
           "Document No.":=DocumentNo;
           INSERT;
          END;
        
          StartDate:=CALCDATE('1M',StartDate);
          EndDate:= CALCDATE('CM',StartDate);
          x:=x-1;
        END;
        */
        getDividendSetup;

        x := CalculationPeriod;
        for i := 1 to CalculationPeriod do begin
            GLAccount.Reset;
            LineNo += 1;
            if i = 1 then begin
                EndDate := CalcDate('CM', StartDate);
                GLAccount.SetRange(GLAccount."Date Filter", 0D, EndDate);
            end else
                GLAccount.SetRange(GLAccount."Date Filter", StartDate, EndDate);
            GLAccount.SetRange(GLAccount."No.", DividendAccount);
            if GLAccount.FindFirst then
                GLAccount.CalcFields(GLAccount."Net Change");

            with DividendCalculationBuffer do begin
                Init;
                "No." := SimulationNo;
                "Entry No" := LineNo;
                "G/L Account" := DividendAccount;
                "Start Date" := StartDate;
                "End Date" := EndDate;
                Amount := Abs(GLAccount."Net Change");
                "Weighted Amount" := Amount * (x / CalculationPeriod);
                "Product Type" := ProductType;
                "Document No." := DocumentNo;
                Insert;
            end;

            StartDate := CalcDate('1M', StartDate);
            EndDate := CalcDate('CM', StartDate);
            x := x - 1;
        end;

    end;


    procedure generateDivdends(CustMemberNo: Code[20])
    var
        GrossDiv: Decimal;
        WTaxDiv: Decimal;
        NetDiv: Decimal;
        FromDate: Date;
        ToDate: Date;
        EntrNo: Integer;
        diaProgress: Dialog;
        MemberNo: label 'Member No: ';
        MemberName: label 'Name: ';
        intProgress: Integer;
        timProgress: Time;
        intProgressI: Integer;
        intProgressTotal: Integer;
        CustMembr: Record Members;
        SavingsAcc: Record "Savings Accounts";
        GeneratingDividends: label 'Generating Dividend :';
        Counter1: Integer;
        Counter2: Integer;
        GrossDividend: Decimal;
    begin
        getDividendSetup;
        /*
        DividendProgression.RESET;
        DividendProgression.SETRANGE(DividendProgression."Start Date",StartDate);
        DividendProgression.SETRANGE("Member No",CustMemberNo);
        IF DividendProgression.FIND('-') THEN
        DividendProgression.DELETEALL;
        
        
        {intProgressI := 0;
        diaProgress.OPEN(GeneratingDividends+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);}
        ProductFactory.SETFILTER(ProductFactory."Product Class Type",'%1',ProductFactory."Product Class Type"::Savings);
        ProductFactory.SETFILTER(ProductFactory."Dividend Calc. Method",'<>%1',ProductFactory."Dividend Calc. Method"::" ");
        IF ProductFactory.FIND('-') THEN BEGIN
         REPEAT
        
        {WITH CustMemb DO BEGIN
          REPEAT}
         SavingsAccounts.SETRANGE(SavingsAccounts."Product Type",ProductFactory."Product ID");
         SavingsAccounts.SETRANGE("Member No.",CustMemberNo);
         IF SavingsAccounts.FIND('-') THEN BEGIN
          intProgressTotal := SavingsAccounts.COUNT;
          REPEAT
        {intProgressI +=1;
          diaProgress.UPDATE(1,intProgressI); }
        
          SavingsAcc := SavingsAccounts;
          YearDateFilter:='..'+FORMAT(EndDate);
        
           CASE ProductFactory."Dividend Calc. Method" OF
        
            ProductFactory."Dividend Calc. Method"::"Flat Rate" :
             BEGIN
              DateFilter:='..'+FORMAT(EndDate);
        
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'>0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  GrossDiv:=(ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)";
                  WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                  NetDiv:= GrossDiv - WTaxDiv; EntrNo+=1;
                  IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                  DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
        
              CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                  SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                  EndDate,StartDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
             END;
        
             ProductFactory."Dividend Calc. Method"::Prorated :
              BEGIN
               FromDate:=StartDate;
               YearDateFilter:='..'+FORMAT(EndDate);
               ToDate:=CALCDATE('-1D',StartDate);
               DateFilter:='..'+FORMAT(CALCDATE('-1D',FromDate));
                   SavingsAcc.RESET;
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(12/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   CALCDATE('-1D',FromDate),CALCDATE('-1D',FromDate),ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=StartDate;
               ToDate:=CALCDATE('1M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.RESET;
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(11/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('1M',StartDate);
               ToDate:=CALCDATE('2M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(10/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('2M',StartDate);
               ToDate:=CALCDATE('3M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(9/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('3M',StartDate);
               ToDate:=CALCDATE('4M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(8/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('4M',StartDate);
               ToDate:=CALCDATE('5M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(7/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                  DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('5M',StartDate);
               ToDate:=CALCDATE('6M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(6/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('6M',StartDate);
               ToDate:=CALCDATE('7M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(5/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('7M',StartDate);
               ToDate:=CALCDATE('8M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(4/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('8M',StartDate);
               ToDate:=CALCDATE('9M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(3/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('9M',StartDate);
               ToDate:=CALCDATE('10M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(2/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
               FromDate:=CALCDATE('10M',StartDate);
               ToDate:=CALCDATE('11M-1D',StartDate);
               DateFilter:=FORMAT(FromDate)+'..'+FORMAT(ToDate);
                   SavingsAcc.SETFILTER(SavingsAcc."Date Filter",DateFilter);
                   SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                   GrossDiv:=((ProductFactory."Interest Rate (Min.)"/100)*SavingsAcc."Balance (LCY)")*(1/12);
                   WTaxDiv:=GrossDiv*(ProductFactory."WithHolding Tax"/100);
                   NetDiv:=GrossDiv - WTaxDiv; EntrNo+=1;
                   IF CustMembr.GET(SavingsAccounts."Member No.") THEN
                   DivPayMode:=CustMembr."Dividend Payment Method";
        
        {//Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                  END;}
               CreateDividendLines(SavingsAcc."No.",TODAY,SavingsAcc."Product Type",SavingsAcc."Product Name",SavingsAcc."Member No.",
                                   SavingsAcc."Balance (LCY)",SavingsAcc."Balance (LCY)",GrossDiv,WTaxDiv,NetDiv,
                                   ToDate,FromDate,ProductFactory."Dividend Calc. Method",EntrNo,DivPayMode);
        
        
              END;
           END;
        //Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  DividendProgression.RESET;
                  DividendProgression.SETRANGE("Account No",SavingsAcc."No.");
                  DividendProgression.SETRANGE("Processing Date",TODAY);
                  IF DividendProgression.FIND('-')THEN
                    DividendProgression.DELETEALL;
                  END;
        
          UNTIL SavingsAccounts.NEXT=0;
         END;
        
         {UNTIL CustMemb.NEXT=0
         END;}
         UNTIL ProductFactory.NEXT=0;
        END;
        {diaProgress.CLOSE;}
        
        GenerateDividendPostingEntries(CustMemberNo);
        {CustMembr.RESET;
        CustMembr.SETCURRENTKEY(CustMembr."No.");
        CustMembr.SETFILTER(CustMembr."No.",DividendProgression."Member No");
        GenerateDividendPostingEntries(CustMembr);}
        */
        getDividendSetup;

        DividendProgression.Reset;
        //DividendProgression.SETRANGE(DividendProgression."Start Date",StartDate);
        DividendProgression.SetRange("Member No", CustMemberNo);
        if DividendProgression.Find('-') then
            DividendProgression.DeleteAll;


        /*intProgressI := 0;
        diaProgress.OPEN(GeneratingDividends+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);*/
        ProductFactory.SetFilter(ProductFactory."Product Class Type", '%1', ProductFactory."product class type"::Savings);
        ProductFactory.SetFilter(ProductFactory."Dividend Calc. Method", '<>%1', ProductFactory."dividend calc. method"::" ");
        //ProductFactory.SETRANGE(
        if ProductFactory.Find('-') then begin
            repeat

                /*WITH CustMemb DO BEGIN
                  REPEAT*/
                SavingsAccounts.SetRange(SavingsAccounts."Product Type", ProductFactory."Product ID");
                SavingsAccounts.SetRange("Member No.", CustMemberNo);
                if SavingsAccounts.Find('-') then begin
                    intProgressTotal := SavingsAccounts.Count;
                    repeat
                        /*intProgressI +=1;
                          diaProgress.UPDATE(1,intProgressI); */

                        SavingsAcc := SavingsAccounts;
                        YearDateFilter := '..' + Format(EndDate);

                        case ProductFactory."Dividend Calc. Method" of

                            ProductFactory."dividend calc. method"::"Flat Rate":
                                begin
                                    DateFilter := '..' + Format(EndDate);

                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Balance (LCY)", '>0');
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := (ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)";
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    //          SavingsAcc.RESET;
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                    //          SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                    //          IF SavingsAcc.FIND('-') THEN BEGIN
                                    //          WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                    //          END;

                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        EndDate, StartDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                end;
                            //END OF FLAT RATE INTEREST COMPUTATION

                            ProductFactory."dividend calc. method"::Prorated:
                                begin
                                    FromDate := StartDate;
                                    YearDateFilter := '..' + Format(EndDate);
                                    ToDate := CalcDate('-1D', StartDate);

                                    DateFilter := '..' + Format(CalcDate('-1D', FromDate));
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.Reset;
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (12 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    // //Withdrawn
                                    //          SavingsAcc.RESET;
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                    //          SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                    //          IF SavingsAcc.FIND('-') THEN BEGIN
                                    //          WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                    //          END;
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        CalcDate('-1D', FromDate), CalcDate('-1D', FromDate), ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := StartDate;
                                    ToDate := CalcDate('1M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.Reset;
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (11 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    //          SavingsAcc.RESET;
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                    //          SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                    //          IF SavingsAcc.FIND('-') THEN BEGIN
                                    //          WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                    //          END;
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('1M', StartDate);
                                    ToDate := CalcDate('2M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (10 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    SavingsAcc.Reset;
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", YearDateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Balance (LCY)", '<=0');
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    if SavingsAcc.Find('-') then begin
                                        WTaxDiv := 0;
                                        GrossDiv := 0;
                                        NetDiv := 0;
                                    end;
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('2M', StartDate);
                                    ToDate := CalcDate('3M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (9 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    //          SavingsAcc.RESET;
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                    //          SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                    //          SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                    //          IF SavingsAcc.FIND('-') THEN BEGIN
                                    //          WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                    //          END;
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('3M', StartDate);
                                    ToDate := CalcDate('4M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (8 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;
                                              */
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('4M', StartDate);
                                    ToDate := CalcDate('5M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (7 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;
                                              */
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('5M', StartDate);
                                    ToDate := CalcDate('6M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (6 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;
                                              */
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('6M', StartDate);
                                    ToDate := CalcDate('7M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (5 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;
                                              */
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('7M', StartDate);
                                    ToDate := CalcDate('8M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    //MESSAGE(DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (4 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;
                                              */
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('8M', StartDate);
                                    ToDate := CalcDate('9M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (3 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('9M', StartDate);
                                    ToDate := CalcDate('10M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (2 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('10M', StartDate);
                                    ToDate := CalcDate('11M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (1 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    //Withdrawn
                                    /*
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);


                                end;
                        end;
                    //Withdrawn
                    /*
                              SavingsAcc.RESET;
                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                              IF SavingsAcc.FIND('-') THEN BEGIN
                              DividendProgression.RESET;
                              DividendProgression.SETRANGE("Account No",SavingsAcc."No.");
                              DividendProgression.SETRANGE("Processing Date",TODAY);
                              IF DividendProgression.FIND('-')THEN
                                DividendProgression.DELETEALL;
                              END;
                    */
                    until SavingsAccounts.Next = 0;
                end;
            //END OF PRORATED RATE INTEREST COMPUTATION
            /*UNTIL CustMemb.NEXT=0
            END;*/
            until ProductFactory.Next = 0;
        end;
        /*diaProgress.CLOSE;*/

        GenerateDividendPostingEntries(CustMemberNo);
        /*CustMembr.RESET;
        CustMembr.SETCURRENTKEY(CustMembr."No.");
        CustMembr.SETFILTER(CustMembr."No.",DividendProgression."Member No");
        GenerateDividendPostingEntries(CustMembr);*/

    end;


    procedure CreateDividendLines(AccountNo: Code[20]; ProcessingDate: Date; ProductID: Code[20]; ProductName: Text; MemberNo: Code[20]; QualifyingShares: Decimal; DivShares: Decimal; GrossDiv: Decimal; DivWHoldingTax: Decimal; NetDiv: Decimal; DivEndDate: Date; DivStartDate: Date; DivCalcMethod: Option " ","Flat Rate",Prorated; EntrNo: Integer; PayMode: Code[20]; Blocked: Option " ",Credit,Debit,All)
    begin
        EntrNo += 1;
        DividendProgression.Init;
        DividendProgression."Entry No." := EntrNo;
        DividendProgression."Account No" := AccountNo;
        DividendProgression."Processing Date" := ProcessingDate;
        DividendProgression."Product Type" := ProductID;
        DividendProgression."Product Name" := PadStr(ProductName, 20);
        DividendProgression."Member No" := MemberNo;
        DividendProgression."Qualifying Shares" := QualifyingShares;
        DividendProgression.Shares := DivShares;
        DividendProgression."Gross Dividends" := GrossDiv;
        DividendProgression."Witholding Tax" := DivWHoldingTax;
        DividendProgression."Net Dividends" := NetDiv;
        DividendProgression."Start Date" := DividendSetUp."Start Date";
        DividendProgression."End Date" := DivEndDate;
        DividendProgression."Dividend Calc. Method" := DivCalcMethod;
        DividendProgression."Payment Mode" := PayMode;
        DividendProgression.Blocked := Blocked;
        //IF DividendProgression."Qualifying Shares">0 THEN
        DividendProgression.Insert;
    end;


    procedure GenerateDividendPostingEntries(CustMemberNo: Code[20])
    var
        DividendProgression: Record "Dividend Progression";
        DividendInstructionsMember: Record "Dividend Instructions - Member";
        DividendInstructionsAmount: Decimal;
        SavingsAccounts: Record "Savings Accounts";
        RunBal: Decimal;
        SCapitalDiff: Decimal;
        GlobalDim1: Code[20];
        GlobalDim2: Code[20];
        TopupShares: label 'Topup Share Capital :-';
        DividendEarned: label 'Dividend Earned :-';
        DividendDeductions: label 'Dividend Deductions :-';
        LoanInterest: label 'Loan Interest :-';
        LoanBills: label 'Loan Bill :-';
        LoanPrincipal: label 'Loan Principal :-';
        LoanApps: Record Loans;
        InterestonLoan: Decimal;
        PrincipalonLoan: Decimal;
        Defaulter: Boolean;
        DividendInstructionsExists: Boolean;
        DividendPostingBuffer: Record "Dividend Posting Buffer";
        EntrNo: Integer;
        CustMembr: Record Members;
        "==": Integer;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        GeneralSetUp: Record "General Set-Up";
        TransactionCharge: label 'Transaction Charge :-';
        ExciseDuty: label 'Excise Duty :-';
        TCharges: Decimal;
        diaProgress: Dialog;
        intProgress: Integer;
        timProgress: Time;
        intProgressI: Integer;
        intProgressTotal: Integer;
        GeneratepostLines: label 'Create Posting Lines :';
        SavingsAccountNo: Code[50];
        SavingsProductID: Code[10];
        SavingsProductName: Text;
        TotalNetAmount: Decimal;
        CreditAccount: Record "Credit Accounts";
        SavingsAcc: Record "Savings Accounts";
        CapitaliazeAcc: Code[20];
        IntPaid: Decimal;
    begin
        DIVARREAS := 0;
        amountcontributed := 0;
        DividendPostingBuffer.Reset;
        DividendPostingBuffer.SetRange("Member No.", CustMemberNo);
        if DividendPostingBuffer.Find('-') then
            DividendPostingBuffer.DeleteAll;

        DividendPostingBuffer.Reset;
        if DividendPostingBuffer.FindLast then
            EntrNo := DividendPostingBuffer."Entry No.";

        /*intProgressI := 0;
        diaProgress.OPEN(GeneratepostLines+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);*/

        getDividendSetup;

        with CustMembr do begin
            CustMembr.SetFilter(CustMembr."No.", CustMemberNo);
            intProgressTotal := CustMembr.Count;
            repeat
                /*
                intProgressI +=1;
                diaProgress.UPDATE(1,intProgressI);*/

                GlobalDim1 := CustMembr."Global Dimension 1 Code";
                GlobalDim2 := CustMembr."Global Dimension 2 Code";

                //Identify Loan Defaulter
                Defaulter := false;
                /*LoanApps.RESET;
                LoanApps.SETRANGE(LoanApps."Member No.",CustMembr."No.");
                LoanApps.SETFILTER("Outstanding Balance",'>0');
                IF LoanApps.FIND('-') THEN BEGIN
                  REPEAT
                    LoanApps.CALCFIELDS("Outstanding Bills");
                    IF (LoanApps."Outstanding Bills"-LoanApps.Repayment)>0 THEN
                     Defaulter:=TRUE; //Identify Loan Defaulter
                    UNTIL LoanApps.NEXT=0;
                    END;*/

                //Identify Members without Dividend Instructions
                DividendInstructionsExists := false;
                DividendInstructionsMember.Reset;
                DividendInstructionsMember.SetRange(DividendInstructionsMember."Member No.", CustMembr."No.");
                if DividendInstructionsMember.FindFirst then
                    DividendInstructionsExists := true; //Identify Members without Dividend Instructions

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.", CustMembr."No.");
                SavingsAccounts.SetFilter(SavingsAccounts."Loan Disbursement Account", '%1', true);
                if SavingsAccounts.Find('+') then begin
                    blockstatus := SavingsAccounts.Blocked;
                    SavingsAccountNo := SavingsAccounts."No.";
                    SavingsProductID := SavingsAccounts."Product Type";
                    SavingsProductName := SavingsAccounts."Product Name";
                end;

                SavingsAcc.Reset;
                SavingsAcc.SetRange("Member No.", CustMembr."No.");
                SavingsAcc.SetRange("Product Category", SavingsAcc."product category"::"Deposit Contribution");
                if SavingsAcc.Find('-') then begin
                    CapitaliazeAcc := SavingsAcc."No.";
                    //get amount contributed
                    SavingsLedgerEntry.Reset;
                    SavingsLedgerEntry.SetRange("Customer No.", SavingsAcc."No.");
                    SavingsLedgerEntry.SetFilter("Posting Date", '%1..%2', 20250101D, Today);
                    SavingsLedgerEntry.SetFilter(Amount, '<%1', 0);
                    //SavingsLedgerEntry.SETFILTER("Document No.",'<>*%1*','ATN');
                    if SavingsLedgerEntry.Find('-') then begin
                        repeat
                            amountcontributed += Abs(SavingsLedgerEntry.Amount);
                        until SavingsLedgerEntry.Next = 0;
                    end;

                end;
                //Member Dividend earned
                RunBal := 0;
                DividendProgression.Reset;
                DividendProgression.SetRange(DividendProgression."Member No", CustMembr."No.");
                DividendProgression.SetRange(posted, false);
                //NEW NOW
                if DividendProgression.Find('-') then begin
                    // DividendProgression.CALCSUMS({DividendProgression."Net Dividends",DividendProgression."Gross Dividends"},DividendProgression."Witholding Tax");
                    if blockstatus <> Blockstatus::Debit then begin
                        RunBal := ROUND(DividendProgression."Net Dividends", 0.01, '=');
                        TotalNetAmount := RunBal;
                        GrossAmount := ROUND(DividendProgression."Gross Dividends", 0.01, '=');
                        GeneralSetUp.Get;
                        GeneralSetUp.TestField("Dividend Payable Account");
                        GeneralSetUp.TestField("Withholding Tax Account");

                        //+++++++++++++++++++++++++++++++++++++++++++++++++++PAYABLE DIV--

                        EntrNo += 1;
                        DividendPostingBuffer.Init;
                        DividendPostingBuffer."Entry No." := EntrNo;
                        DividendPostingBuffer."Posting Date" := Today;
                        DividendPostingBuffer."Document No." := 'DIV-';
                        DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::"G/L Account";
                        DividendPostingBuffer."Account No." := GeneralSetUp."Dividend Payable Account";
                        DividendPostingBuffer.Description := PadStr('DIV PAY-' + ' ' + CustMembr."No.", 50); //*
                        DividendPostingBuffer."Member No." := CustMembr."No.";
                        DividendPostingBuffer.Amount := GrossAmount;//ROUND(DividendProgression."Gross Dividends",0.01,'=');
                        DividendPostingBuffer."Debit Amount" := GrossAmount;//ROUND(DividendPostingBuffer.Amount,0.01,'=');
                        DividendPostingBuffer."Credit Amount" := 0;
                        ;
                        //DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::"Interest Paid";
                        //IF ProductFactory.GET(SavingsAccounts."Product Type")
                        //DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                        DividendPostingBuffer."Product Type Name" := PadStr(CustMembr.Name, 20);
                        DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                        DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                        if DividendPostingBuffer.Amount <> 0 then
                            DividendPostingBuffer.Insert;

                        //IF amountcontributed>0 THEN ERROR('stop %1',amountcontributed);
                        //++++++++++++++++++++++++++++++++++++++++++++++++++++PAYABLE DIV---
                        //divident arrears
                        if amountcontributed < (0.1 * RunBal) then begin

                            // DIVARREAS:=0;
                            DIVARREAS := ((0.1 * RunBal) - amountcontributed);
                            if DIVARREAS <= 0 then DIVARREAS := 0;
                            if CustMembr."Member Segment" = 'STAFF' then DIVARREAS := 0;
                            // DIVARREAS:=0.1*RunBal;
                            if DIVARREAS > 6000 then DIVARREAS := 6000;
                            //ERROR('amountcontr %1 runbal%2 arreas%3',amountcontributed,RunBal,DIVARREAS);

                            EntrNo += 1;
                            DividendPostingBuffer.Init;
                            DividendPostingBuffer."Entry No." := EntrNo;
                            DividendPostingBuffer."Posting Date" := Today;
                            DividendPostingBuffer."Document No." := 'DIV-';
                            DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Savings;//"G/L Account";
                            DividendPostingBuffer."Account No." := CapitaliazeAcc;//GeneralSetUp."Withholding Tax Account";
                            DividendPostingBuffer.Description := PadStr('Div Deposits Boosting', 50);//+'W-Tax ' + CustMembr."No.",50); //*
                            DividendPostingBuffer."Member No." := CustMembr."No.";
                            DividendPostingBuffer.Amount := -DIVARREAS;//-ROUND(DividendProgression."Witholding Tax",0.01,'=');
                            DividendPostingBuffer."Debit Amount" := 0;
                            DividendPostingBuffer."Credit Amount" := ROUND(DividendPostingBuffer.Amount, 0.01, '=');
                            //DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::"Interest Paid";
                            //IF ProductFactory.GET(SavingsAccounts."Product Type")
                            //DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                            DividendPostingBuffer."Product Type Name" := PadStr(CustMembr.Name, 20);
                            DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                            DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                            if DividendPostingBuffer.Amount <> 0 then
                                DividendPostingBuffer.Insert;
                            GrossAmount -= ROUND(DIVARREAS, 0.01, '=');//)DividendProgression."Witholding Tax",0.01,'=');
                                                                       //
                                                                       /*     EntrNo+=1;
                                                                       DividendPostingBuffer.INIT;
                                                                       DividendPostingBuffer."Entry No.":=EntrNo;
                                                                       DividendPostingBuffer."Posting Date":=TODAY;
                                                                       DividendPostingBuffer."Document No.":='DIV-';
                                                                       DividendPostingBuffer."Account Type":=DividendPostingBuffer."Account Type"::Savings;//"G/L Account";
                                                                       DividendPostingBuffer."Account No.":=SavingsAccountNo;//GeneralSetUp."Dividend Payable Account";
                                                                       DividendPostingBuffer.Description:=PADSTR('Div Deposits Boosting-' +' ' + CustMembr."No.",50); //*
                                                                       DividendPostingBuffer."Member No.":=CustMembr."No.";
                                                                       DividendPostingBuffer.Amount:=DIVARREAS;//GrossAmount;//ROUND(DividendProgression."Gross Dividends",0.01,'=');
                                                                       DividendPostingBuffer."Debit Amount":=DIVARREAS;//GrossAmount;//ROUND(DividendPostingBuffer.Amount,0.01,'=');
                                                                       DividendPostingBuffer."Credit Amount":=0;;
                                                                       //DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::"Interest Paid";
                                                                       //IF ProductFactory.GET(SavingsAccounts."Product Type")
                                                                       //DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                                                                       DividendPostingBuffer."Product Type Name":=PADSTR(CustMembr.Name,20);
                                                                       DividendPostingBuffer."Shortcut Dimension 1 Code":=GlobalDim1;
                                                                       DividendPostingBuffer."Shortcut Dimension 2 Code":=GlobalDim2;
                                                                       IF DividendPostingBuffer.Amount <>0 THEN
                                                                       DividendPostingBuffer.INSERT;*/
                        end;
                        //div arrears
                        //--------------------------------------------------------CAPITALIZE

                        if (GrossAmount) <= DividendSetUp."Minimum Capitalized" then begin

                            if CustMembr."Tax Exempted" = false then begin
                                EntrNo += 1;
                                DividendPostingBuffer.Init;
                                DividendPostingBuffer."Entry No." := EntrNo;
                                DividendPostingBuffer."Posting Date" := Today;
                                DividendPostingBuffer."Document No." := 'DIV-';
                                DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::"G/L Account";
                                DividendPostingBuffer."Account No." := GeneralSetUp."Withholding Tax Account";
                                DividendPostingBuffer.Description := PadStr('DIV PAY-' + 'W-Tax ' + CustMembr."No.", 50); //*
                                DividendPostingBuffer."Member No." := CustMembr."No.";
                                DividendPostingBuffer.Amount := -ROUND(DividendProgression."Witholding Tax", 0.01, '=');
                                DividendPostingBuffer."Debit Amount" := 0;
                                DividendPostingBuffer."Credit Amount" := ROUND(DividendPostingBuffer.Amount, 0.01, '=');
                                //DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::"Interest Paid";
                                //IF ProductFactory.GET(SavingsAccounts."Product Type")
                                //DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                                DividendPostingBuffer."Product Type Name" := PadStr(CustMembr.Name, 20);
                                DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                if DividendPostingBuffer.Amount <> 0 then
                                    DividendPostingBuffer.Insert;
                                GrossAmount -= ROUND(DividendProgression."Witholding Tax", 0.01, '=');
                            end;

                            EntrNo += 1;
                            DividendPostingBuffer.Init;
                            DividendPostingBuffer."Entry No." := EntrNo;
                            DividendPostingBuffer."Posting Date" := Today;
                            DividendPostingBuffer."Document No." := 'DIV-';
                            DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Savings;
                            DividendPostingBuffer."Account No." := CapitaliazeAcc;
                            DividendPostingBuffer.Description := PadStr('DIV PAY-' + ' ' + CustMembr."No.", 50); //*
                            DividendPostingBuffer."Member No." := CustMembr."No.";
                            DividendPostingBuffer.Amount := GrossAmount;//ROUND(DividendProgression."Gross Dividends",0.01,'=');
                            DividendPostingBuffer."Debit Amount" := 0;//ROUND(DividendPostingBuffer.Amount,0.01,'=');
                            DividendPostingBuffer."Credit Amount" := GrossAmount;
                            //DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::"Interest Paid";
                            //IF ProductFactory.GET(SavingsAccounts."Product Type")
                            //DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                            DividendPostingBuffer."Product Type Name" := PadStr(CustMembr.Name, 20);
                            DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                            DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                            if DividendPostingBuffer.Amount <> 0 then
                                DividendPostingBuffer.Insert;

                            GrossAmount -= Abs(DividendPostingBuffer.Amount);

                            //--------------------------------------------------------CAPITALIZE

                        end else begin  //-----OTHER MEMBERS CAPITALIZING
                                        //+++++++++++++++++++++++++++++++++++++++++++++++++++W-TAX--SRATR;
                            if CustMembr."Tax Exempted" = false then begin
                                EntrNo += 1;
                                DividendPostingBuffer.Init;
                                DividendPostingBuffer."Entry No." := EntrNo;
                                DividendPostingBuffer."Posting Date" := Today;
                                DividendPostingBuffer."Document No." := 'DIV-';
                                DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::"G/L Account";
                                DividendPostingBuffer."Account No." := GeneralSetUp."Withholding Tax Account";
                                DividendPostingBuffer.Description := PadStr('DIV PAY-' + 'W-Tax ' + CustMembr."No.", 50); //*
                                DividendPostingBuffer."Member No." := CustMembr."No.";
                                DividendPostingBuffer.Amount := -ROUND(DividendProgression."Witholding Tax", 0.01, '=');
                                DividendPostingBuffer."Debit Amount" := 0;
                                DividendPostingBuffer."Credit Amount" := ROUND(DividendPostingBuffer.Amount, 0.01, '=');
                                //DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::"Interest Paid";
                                //IF ProductFactory.GET(SavingsAccounts."Product Type")
                                //DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                                DividendPostingBuffer."Product Type Name" := PadStr(CustMembr.Name, 20);
                                DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                if DividendPostingBuffer.Amount <> 0 then
                                    DividendPostingBuffer.Insert;
                                GrossAmount -= ROUND(DividendProgression."Witholding Tax", 0.01, '=');
                            end;// ELSE
                                //RunBal+=ROUND(DividendProgression."Witholding Tax",0.01,'=');

                            //+++++++++++++++++++++++++++++++++++++++++++++++++++W-TAX--END;

                            //++++++++++++++++++++++++++++++++++++++++++++++++Dividend Loan
                            LoanApps.Reset;
                            LoanApps.SetRange(LoanApps."Member No.", CustMembr."No.");
                            LoanApps.SetFilter("Outstanding Balance", '>%1', 0);
                            LoanApps.SetRange("Recovery Mode", LoanApps."recovery mode"::Dividend);
                            if LoanApps.Find('-') then begin
                                repeat
                                    LoanApps.CalcFields(LoanApps."Outstanding Interest", LoanApps."Outstanding Bills", LoanApps."Outstanding Balance");
                                    if LoanApps."Outstanding Interest" > 0 then begin
                                        EntrNo += 1;
                                        DividendPostingBuffer.Init;
                                        DividendPostingBuffer."Entry No." := EntrNo;
                                        DividendPostingBuffer."Posting Date" := Today;
                                        DividendPostingBuffer."Document No." := 'DIV-';
                                        DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Credit;
                                        DividendPostingBuffer."Account No." := LoanApps."Loan Account";
                                        DividendPostingBuffer.Description := PadStr(LoanInterest + ' ' + SavingsAccounts."No." + ' LNo:' + LoanApps."Loan No.", 50); //*
                                        DividendPostingBuffer."Member No." := CustMembr."No.";
                                        // IF GrossAmount > LoanApps."Outstanding Interest" THEN
                                        DividendPostingBuffer.Amount := -ROUND(LoanApps."Outstanding Interest", 0.01, '=');
                                        // ELSE
                                        // DividendPostingBuffer.Amount:=-GrossAmount;
                                        DividendPostingBuffer."Debit Amount" := 0;
                                        DividendPostingBuffer."Credit Amount" := DividendPostingBuffer.Amount;//-GrossAmount;//ROUND(DividendPostingBuffer.Amount,0.01,'=');
                                        DividendPostingBuffer."Loan No" := LoanApps."Loan No.";
                                        // ERROR('stop12');
                                        DividendPostingBuffer."Transaction Type" := DividendPostingBuffer."transaction type"::"Interest Paid";
                                        DividendPostingBuffer."Product Type" := LoanApps."Loan Product Type";
                                        DividendPostingBuffer."Product Type Name" := PadStr(LoanApps."Loan Product Type Name", 20);
                                        if CreditAccount.Get(LoanApps."Loan Account") then
                                            DividendPostingBuffer.Blocked := CreditAccount.Blocked;
                                        DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                        DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                        if DividendPostingBuffer.Amount <> 0 then
                                            DividendPostingBuffer.Insert;
                                        RunBal -= ROUND(Abs(DividendPostingBuffer.Amount), 0.01, '=');
                                        GrossAmount -= ROUND(Abs(DividendPostingBuffer.Amount), 0.01, '=');
                                    end;

                                    if LoanApps."Outstanding Balance" > 0 then begin

                                        EntrNo += 1;
                                        DividendPostingBuffer.Init;
                                        DividendPostingBuffer."Entry No." := EntrNo;
                                        DividendPostingBuffer."Posting Date" := Today;
                                        DividendPostingBuffer."Document No." := 'DIV-';
                                        DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Credit;
                                        DividendPostingBuffer."Account No." := LoanApps."Loan Account";
                                        DividendPostingBuffer.Description := PadStr(LoanPrincipal + ' ' + SavingsAccounts."No." + ' LNo:' + LoanApps."Loan No.", 50); //*
                                        DividendPostingBuffer."Member No." := CustMembr."No.";
                                        // IF GrossAmount > LoanApps."Outstanding Balance" THEN
                                        DividendPostingBuffer.Amount := -ROUND(LoanApps."Outstanding Balance", 0.01, '=');
                                        // ELSE
                                        // DividendPostingBuffer.Amount:=-LoanApps."Outstanding Balance";//GrossAmount;
                                        DividendPostingBuffer."Debit Amount" := 0;
                                        DividendPostingBuffer."Credit Amount" := LoanApps."Outstanding Balance";//DividendPostingBuffer.Amount;//-GrossAmount;//ROUND(DividendPostingBuffer.Amount,0.01,'=');
                                        DividendPostingBuffer."Loan No" := LoanApps."Loan No.";
                                        DividendPostingBuffer."Transaction Type" := DividendPostingBuffer."transaction type"::Repayment;
                                        DividendPostingBuffer."Product Type" := LoanApps."Loan Product Type";
                                        DividendPostingBuffer."Product Type Name" := PadStr(LoanApps."Loan Product Type Name", 20);
                                        if CreditAccount.Get(LoanApps."Loan Account") then
                                            DividendPostingBuffer.Blocked := CreditAccount.Blocked;
                                        DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                        DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                        if DividendPostingBuffer.Amount <> 0 then
                                            DividendPostingBuffer.Insert;

                                        RunBal -= Abs(DividendPostingBuffer.Amount);
                                        GrossAmount -= Abs(DividendPostingBuffer.Amount);
                                        /*
                                             EntrNo+=1;
                                             DividendPostingBuffer.INIT;
                                             DividendPostingBuffer."Entry No.":=EntrNo;
                                             DividendPostingBuffer."Posting Date":=TODAY;
                                             DividendPostingBuffer."Document No.":='DIV-';
                                             DividendPostingBuffer."Account Type":=DividendPostingBuffer."Account Type"::Credit;
                                             DividendPostingBuffer."Account No.":=LoanApps."Loan Account";
                                             DividendPostingBuffer.Description:=PADSTR(LoanBills + ' ' + SavingsAccounts."No." + ' LNo:' + LoanApps."Loan No.",50); //*
                                             DividendPostingBuffer."Member No.":=CustMembr."No.";
                                             //IF GrossAmount+ABS(DividendPostingBuffer.Amount) > LoanApps."Outstanding Balance" THEN
                                             DividendPostingBuffer.Amount:=-(DividendPostingBuffer.Amount);
                                             //ELSE
                                             //DividendPostingBuffer.Amount:=-RunBal+ABS(ROUND((DividendPostingBuffer.Amount),0.01,'='));
                                             DividendPostingBuffer."Debit Amount":=0;
                                             DividendPostingBuffer."Credit Amount":=(DividendPostingBuffer.Amount);
                                             DividendPostingBuffer."Loan No":=LoanApps."Loan No.";
                                             DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::Bills;
                                             DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                                             DividendPostingBuffer."Product Type Name":=PADSTR(LoanApps."Loan Product Type Name",20);
                                             DividendPostingBuffer."Bal. Account Type":=DividendPostingBuffer."Account Type"::"G/L Account";
                                             IF ProductFactory.GET(LoanApps."Loan Product Type")THEN
                                             DividendPostingBuffer."Bal. Account No.":=ProductFactory."Bill Account Paid";
                                             IF CreditAccount.GET(LoanApps."Loan Account") THEN
                                               DividendPostingBuffer.Blocked:=CreditAccount.Blocked;
                                             DividendPostingBuffer."Shortcut Dimension 1 Code":=GlobalDim1;
                                             DividendPostingBuffer."Shortcut Dimension 2 Code":=GlobalDim2;
                                             IF DividendPostingBuffer.Amount <>0 THEN
                                             DividendPostingBuffer.INSERT;*/
                                        //ERROR('stop');

                                    end;
                                until LoanApps.Next = 0;
                            end;//End Dividend Loan

                            ///DividendInstructionsExists

                            if DividendInstructionsExists = true then begin
                                DividendInstructionsReco := 0;
                                DividendInstructions.Reset;
                                DividendInstructions.SetCurrentkey(Priority);
                                DividendInstructions.SetRange("Member No.", CustMembr."No.");
                                if DividendInstructions.Find('-') then begin
                                    repeat
                                        if GrossAmount > 0 then begin
                                            if DividendInstructions."Account Type" <> DividendInstructions."account type"::Credit then begin
                                                EntrNo += 1;
                                                DividendPostingBuffer.Init;
                                                DividendPostingBuffer."Entry No." := EntrNo;
                                                DividendPostingBuffer."Posting Date" := Today;
                                                DividendPostingBuffer."Document No." := 'DIV-';
                                                DividendPostingBuffer."Account Type" := DividendInstructions."Account Type";
                                                DividendPostingBuffer."Account No." := DividendInstructions."Account No.";
                                                DividendPostingBuffer.Description := PadStr('Div' + CustMembr."No." + '-' + CustMembr.Name, 50);
                                                DividendPostingBuffer."Member No." := CustMembr."No.";
                                                if CreditAccount.Get(DividendInstructions."Account No.") then
                                                    DividendPostingBuffer.Blocked := CreditAccount.Blocked;
                                                if SavingsAcc.Get(DividendInstructions."Account No.") then
                                                    DividendPostingBuffer.Blocked := SavingsAcc.Blocked;
                                                if DividendInstructions."Recovery Type" = DividendInstructions."recovery type"::"Based on Amount" then begin
                                                    if GrossAmount > DividendInstructions.Amount then
                                                        DividendPostingBuffer.Amount := -ROUND(DividendInstructions.Amount, 0.01, '=')
                                                    else
                                                        DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                end else begin
                                                    if GrossAmount > ((DividendInstructions.Amount / 100) * TotalNetAmount) then
                                                        DividendPostingBuffer.Amount := -ROUND(((DividendInstructions.Amount / 100) * TotalNetAmount), 0.01, '=')
                                                    else
                                                        DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                end;
                                                DividendPostingBuffer."Debit Amount" := 0;//TCharges*(GeneralSetUp."Excise Duty (%)"/100);
                                                DividendPostingBuffer."Credit Amount" := DividendPostingBuffer.Amount;
                                                DividendPostingBuffer."Loan No" := DividendInstructions."Loan No.";
                                                DividendPostingBuffer."Product Type" := DividendInstructions."Product Type";
                                                if ProductFactory.Get(DividendInstructions."Product Type") then
                                                    DividendPostingBuffer."Product Type Name" := PadStr(ProductFactory."Product Description", 20)
                                                else
                                                    DividendPostingBuffer."Product Type Name" := PadStr('Div Payment to-', 20);
                                                DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                                DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                                //DividendPostingBuffer."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type"::"G/L Account";
                                                //DividendPostingBuffer."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
                                                if DividendPostingBuffer.Amount <> 0 then
                                                    DividendPostingBuffer.Insert;
                                                // END;
                                                RunBal := RunBal - Abs(ROUND((DividendPostingBuffer.Amount), 0.01, '='));
                                                GrossAmount -= Abs(DividendPostingBuffer.Amount);
                                            end else //END OF NOT CREDIT
                                                     //BEGIN OF CREDIT
                                                if DividendInstructions."Account Type" = DividendInstructions."account type"::Credit then begin
                                                    IntPaid := 0;
                                                    LoanApps.Reset;
                                                    LoanApps.SetRange("Loan No.", DividendInstructions."Loan No.");
                                                    if LoanApps.Find('-') then begin
                                                        LoanApps.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                                                        if LoanApps."Outstanding Interest" > 0 then begin
                                                            EntrNo += 1;
                                                            DividendPostingBuffer.Init;
                                                            DividendPostingBuffer."Entry No." := EntrNo;
                                                            DividendPostingBuffer."Posting Date" := Today;
                                                            DividendPostingBuffer."Document No." := 'DIV-';
                                                            DividendPostingBuffer."Account Type" := DividendInstructions."Account Type";
                                                            DividendPostingBuffer."Account No." := DividendInstructions."Account No.";
                                                            DividendPostingBuffer.Description := PadStr('Div' + CustMembr."No." + '-' + CustMembr.Name, 50);
                                                            DividendPostingBuffer."Member No." := CustMembr."No.";
                                                            if CreditAccount.Get(DividendInstructions."Account No.") then
                                                                DividendPostingBuffer.Blocked := CreditAccount.Blocked;
                                                            if SavingsAcc.Get(DividendInstructions."Account No.") then
                                                                DividendPostingBuffer.Blocked := SavingsAcc.Blocked;
                                                            if DividendInstructions."Recovery Type" = DividendInstructions."recovery type"::"Based on Amount" then begin
                                                                if GrossAmount > DividendInstructions.Amount then
                                                                    DividendPostingBuffer.Amount := -ROUND(DividendInstructions.Amount, 0.01, '=')
                                                                else
                                                                    DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                            end else begin
                                                                if GrossAmount > ((DividendInstructions.Amount / 100) * TotalNetAmount) then
                                                                    DividendPostingBuffer.Amount := -ROUND(((DividendInstructions.Amount / 100) * TotalNetAmount), 0.01, '=')
                                                                else
                                                                    DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                            end;
                                                            DividendPostingBuffer."Debit Amount" := 0;//TCharges*(GeneralSetUp."Excise Duty (%)"/100);
                                                            if Abs(DividendPostingBuffer.Amount) < LoanApps."Outstanding Interest" then begin
                                                                DividendPostingBuffer.Amount := DividendPostingBuffer.Amount;
                                                                IntPaid := DividendPostingBuffer.Amount;
                                                            end else begin
                                                                DividendPostingBuffer.Amount := LoanApps."Outstanding Interest" * -1;
                                                                IntPaid := DividendPostingBuffer.Amount;
                                                            end;
                                                            DividendPostingBuffer."Credit Amount" := DividendPostingBuffer.Amount;
                                                            DividendPostingBuffer."Loan No" := DividendInstructions."Loan No.";
                                                            DividendPostingBuffer."Product Type" := DividendInstructions."Product Type";
                                                            // ERROR('stop');

                                                            DividendPostingBuffer."Transaction Type" := DividendPostingBuffer."transaction type"::"Interest Paid";
                                                            if ProductFactory.Get(DividendInstructions."Product Type") then
                                                                DividendPostingBuffer."Product Type Name" := PadStr(ProductFactory."Product Description", 20)
                                                            else
                                                                DividendPostingBuffer."Product Type Name" := PadStr('Div Payment to-', 20);
                                                            DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                                            DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                                            //DividendPostingBuffer."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type"::"G/L Account";
                                                            //DividendPostingBuffer."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
                                                            if DividendPostingBuffer.Amount <> 0 then
                                                                DividendPostingBuffer.Insert;
                                                            RunBal := RunBal - Abs(ROUND((DividendPostingBuffer.Amount), 0.01, '='));
                                                            GrossAmount -= Abs(DividendPostingBuffer.Amount);
                                                        end;
                                                    end;//OUTSTANDING INTEREST >0
                                                    if LoanApps."Outstanding Balance" > 0 then begin

                                                        EntrNo += 1;
                                                        DividendPostingBuffer.Init;
                                                        DividendPostingBuffer."Entry No." := EntrNo;
                                                        DividendPostingBuffer."Posting Date" := Today;
                                                        DividendPostingBuffer."Document No." := 'DIV-';
                                                        DividendPostingBuffer."Account Type" := DividendInstructions."Account Type";
                                                        DividendPostingBuffer."Account No." := DividendInstructions."Account No.";
                                                        DividendPostingBuffer.Description := PadStr('Div' + CustMembr."No." + '-' + CustMembr.Name, 50);
                                                        DividendPostingBuffer."Member No." := CustMembr."No.";
                                                        if CreditAccount.Get(DividendInstructions."Account No.") then
                                                            DividendPostingBuffer.Blocked := CreditAccount.Blocked;
                                                        if SavingsAcc.Get(DividendInstructions."Account No.") then
                                                            DividendPostingBuffer.Blocked := SavingsAcc.Blocked;
                                                        if DividendInstructions."Recovery Type" = DividendInstructions."recovery type"::"Based on Amount" then begin
                                                            if GrossAmount > (DividendInstructions.Amount + IntPaid) then
                                                                DividendPostingBuffer.Amount := -ROUND((DividendInstructions.Amount + IntPaid), 0.01, '=')
                                                            else
                                                                DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                        end else begin
                                                            if GrossAmount > ((DividendInstructions.Amount / 100) * TotalNetAmount) then
                                                                DividendPostingBuffer.Amount := -ROUND(((DividendInstructions.Amount / 100) * TotalNetAmount), 0.01, '=')
                                                            else
                                                                DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                        end;
                                                        DividendPostingBuffer."Debit Amount" := 0;//TCharges*(GeneralSetUp."Excise Duty (%)"/100);
                                                        if Abs(DividendPostingBuffer.Amount) < LoanApps."Outstanding Balance" then begin
                                                            DividendPostingBuffer.Amount := (DividendPostingBuffer.Amount);
                                                        end else begin
                                                            DividendPostingBuffer.Amount := (DividendPostingBuffer.Amount) * -1;//LoanApps."Outstanding Balance"*-1;
                                                        end;
                                                        DividendPostingBuffer."Transaction Type" := DividendPostingBuffer."transaction type"::Repayment;
                                                        DividendPostingBuffer."Credit Amount" := DividendPostingBuffer.Amount;
                                                        DividendPostingBuffer."Loan No" := DividendInstructions."Loan No.";
                                                        DividendPostingBuffer."Product Type" := DividendInstructions."Product Type";
                                                        if ProductFactory.Get(DividendInstructions."Product Type") then
                                                            DividendPostingBuffer."Product Type Name" := PadStr(ProductFactory."Product Description", 20)
                                                        else
                                                            DividendPostingBuffer."Product Type Name" := PadStr('Div Payment to-', 20);
                                                        DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                                        DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                                        //DividendPostingBuffer."Bal. Account Type":=DividendPostingBuffer."Bal. Account Type"::"G/L Account";
                                                        //DividendPostingBuffer."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
                                                        if DividendPostingBuffer.Amount <> 0 then
                                                            DividendPostingBuffer.Insert;
                                                        RunBal := RunBal - Abs(ROUND((DividendPostingBuffer.Amount), 0.01, '='));
                                                        GrossAmount -= Abs(DividendPostingBuffer.Amount);
                                                        //END;
                                                    end;//OUTSTANDING INTEREST >0
                                                end;//END OF LOANAPPS
                                        end;
                                    until DividendInstructions.Next = 0;

                                end;
                            end;

                            /*CASE Defaulter OF
                             Defaulter = TRUE : BEGIN*/
                            if Defaulter = true then begin

                                if DividendSetUp."Defaulter Recovery" then begin

                                    LoanApps.Reset;
                                    LoanApps.SetRange(LoanApps."Member No.", CustMembr."No.");
                                    if LoanApps.Find('-') then begin
                                        repeat
                                            LoanApps.CalcFields(LoanApps."Outstanding Interest", LoanApps."Outstanding Bills", LoanApps."Outstanding Balance");
                                            if (LoanApps."Outstanding Bills" - LoanApps.Repayment) > 0 then begin
                                                if LoanApps."Outstanding Interest" > 0 then begin
                                                    EntrNo += 1;
                                                    DividendPostingBuffer.Init;
                                                    DividendPostingBuffer."Entry No." := EntrNo;
                                                    DividendPostingBuffer."Posting Date" := Today;
                                                    DividendPostingBuffer."Document No." := 'DIV-';
                                                    DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Credit;
                                                    DividendPostingBuffer."Account No." := LoanApps."Loan Account";
                                                    if CreditAccount.Get(LoanApps."Loan Account") then
                                                        DividendPostingBuffer.Blocked := CreditAccount.Blocked;
                                                    DividendPostingBuffer.Description := PadStr(LoanInterest + ' DFTL ' + SavingsAccounts."No." + ' LNo:' + LoanApps."Loan No.", 50); //*
                                                    DividendPostingBuffer."Member No." := CustMembr."No.";
                                                    if GrossAmount > LoanApps."Outstanding Interest" then
                                                        DividendPostingBuffer.Amount := -ROUND(LoanApps."Outstanding Interest", 0.01, '=')
                                                    else
                                                        DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                    DividendPostingBuffer."Debit Amount" := 0;
                                                    DividendPostingBuffer."Credit Amount" := DividendPostingBuffer.Amount;
                                                    DividendPostingBuffer."Loan No" := LoanApps."Loan No.";
                                                    // ERROR('stop1');
                                                    DividendPostingBuffer."Transaction Type" := DividendPostingBuffer."transaction type"::"Interest Paid";
                                                    DividendPostingBuffer."Product Type" := LoanApps."Loan Product Type";
                                                    DividendPostingBuffer."Product Type Name" := PadStr(LoanApps."Loan Product Type Name", 20);
                                                    DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                                    DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                                    if DividendPostingBuffer.Amount <> 0 then
                                                        DividendPostingBuffer.Insert;
                                                    RunBal -= ROUND(Abs(DividendPostingBuffer.Amount), 0.01, '=');
                                                    GrossAmount -= Abs(DividendPostingBuffer.Amount);
                                                end;//ERROR('STOPSESSION');

                                                if LoanApps."Outstanding Bills" > 0 then begin
                                                    /*  EntrNo+=1;
                                                      DividendPostingBuffer.INIT;
                                                      DividendPostingBuffer."Entry No.":=EntrNo;
                                                      DividendPostingBuffer."Posting Date":=TODAY;
                                                      DividendPostingBuffer."Document No.":='DIV-';
                                                      DividendPostingBuffer."Account Type":=DividendPostingBuffer."Account Type"::Credit;
                                                      DividendPostingBuffer."Account No.":=LoanApps."Loan Account";
                                                      DividendPostingBuffer.Description:=PADSTR(LoanBills + ' DFTL ' + SavingsAccounts."No." + ' LNo:' + LoanApps."Loan No.",50); //*
                                                      DividendPostingBuffer."Member No.":=CustMembr."No.";
                                                      IF GrossAmount > LoanApps."Outstanding Bills" THEN
                                                      DividendPostingBuffer.Amount:=-ROUND(LoanApps."Outstanding Bills",0.01,'=')
                                                      ELSE
                                                      DividendPostingBuffer.Amount:=-GrossAmount;//ROUND(RunBal,0.01,'=');
                                                      DividendPostingBuffer."Debit Amount":=0;
                                                      DividendPostingBuffer."Credit Amount":=(DividendPostingBuffer.Amount);//ROUND(DividendPostingBuffer.Amount,0.01,'=');
                                                      DividendPostingBuffer."Loan No":=LoanApps."Loan No.";
                                                      DividendPostingBuffer."Transaction Type":=DividendPostingBuffer."Transaction Type"::Bills;
                                                      DividendPostingBuffer."Product Type":=LoanApps."Loan Product Type";
                                                      DividendPostingBuffer."Product Type Name":=PADSTR(LoanApps."Loan Product Type Name",20);
                                                      DividendPostingBuffer."Bal. Account Type":=DividendPostingBuffer."Account Type"::"G/L Account";
                                                      IF ProductFactory.GET(LoanApps."Loan Product Type")THEN
                                                      DividendPostingBuffer."Bal. Account No.":=ProductFactory."Bill Account Paid";
                                                      IF CreditAccount.GET(LoanApps."Loan Account") THEN
                                                        DividendPostingBuffer.Blocked:=CreditAccount.Blocked;
                                                      DividendPostingBuffer."Shortcut Dimension 1 Code":=GlobalDim1;
                                                      DividendPostingBuffer."Shortcut Dimension 2 Code":=GlobalDim2;
                                                      IF DividendPostingBuffer.Amount <>0 THEN
                                                      DividendPostingBuffer.INSERT;
                                                      RunBal-=ABS(DividendPostingBuffer.Amount);
                                                      GrossAmount-=ABS(DividendPostingBuffer.Amount);*/
                                                    // IF LoanApps."Outstanding Balance" >0 THEN BEGIN
                                                    EntrNo += 1;
                                                    DividendPostingBuffer.Init;
                                                    DividendPostingBuffer."Entry No." := EntrNo;
                                                    DividendPostingBuffer."Posting Date" := Today;
                                                    DividendPostingBuffer."Document No." := 'DIV-';
                                                    DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Credit;
                                                    DividendPostingBuffer."Account No." := LoanApps."Loan Account";
                                                    DividendPostingBuffer.Description := PadStr(LoanPrincipal + ' DFTL ' + SavingsAccounts."No." + ' LNo:' + LoanApps."Loan No.", 50); //*
                                                    DividendPostingBuffer."Member No." := CustMembr."No.";
                                                    if RunBal > LoanApps."Outstanding Bills" then
                                                        DividendPostingBuffer.Amount := -ROUND(LoanApps."Outstanding Bills", 0.01, '=')
                                                    else
                                                        DividendPostingBuffer.Amount := -GrossAmount;//ROUND(RunBal,0.01,'=');
                                                    DividendPostingBuffer."Debit Amount" := 0;
                                                    DividendPostingBuffer."Credit Amount" := DividendPostingBuffer.Amount;
                                                    DividendPostingBuffer."Loan No" := LoanApps."Loan No.";
                                                    DividendPostingBuffer."Transaction Type" := DividendPostingBuffer."transaction type"::Repayment;
                                                    DividendPostingBuffer."Product Type" := LoanApps."Loan Product Type";
                                                    DividendPostingBuffer."Product Type Name" := PadStr(LoanApps."Loan Product Type Name", 20);
                                                    DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                                                    DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                                                    if CreditAccount.Get(LoanApps."Loan Account") then
                                                        DividendPostingBuffer.Blocked := CreditAccount.Blocked;
                                                    if DividendPostingBuffer.Amount <> 0 then
                                                        DividendPostingBuffer.Insert;
                                                    RunBal -= Abs(DividendPostingBuffer.Amount);
                                                    GrossAmount -= Abs(DividendPostingBuffer.Amount);
                                                end;
                                            end;
                                        //MESSAGE('Member No :%1 Loan No :%2 Balance :%3 RunBal :%4',CustMembr."No.",LoanApps."Loan No.",LoanApps."Outstanding Balance",RunBal);
                                        until LoanApps.Next = 0;
                                    end;
                                end;
                            end;//Recovery Defaulter Loans



                            ///+++++++++++++++++++++++Dividend Earned
                            ChargeAmount := 0;
                            TransactionCharges.Reset;
                            TransactionCharges.SetRange(TransactionCharges."Transaction Type", DividendSetUp."Transaction Type");
                            if TransactionCharges.Find('-') then begin
                                repeat
                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" then
                                        ChargeAmount += (GrossAmount * TransactionCharges."Percentage of Amount") * 0.01
                                    else
                                        ChargeAmount += TransactionCharges."Charge Amount";

                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                        if TariffDetails.Find('-') then begin
                                            repeat
                                                if (GrossAmount >= TariffDetails."Lower Limit") and (GrossAmount <= TariffDetails."Upper Limit") then begin
                                                    if TariffDetails."Use Percentage" then
                                                        ChargeAmount += GrossAmount * TariffDetails.Percentage * 0.01
                                                    else
                                                        ChargeAmount += TariffDetails."Charge Amount";
                                                end;
                                            until TariffDetails.Next = 0;
                                        end;
                                    end;
                                until TransactionCharges.Next = 0;
                                TCharges := ChargeAmount;
                            end;
                        end; //Member Dividend earned

                        //++++++++++++++++++++Charges
                        if (GrossAmount - TCharges) > DividendSetUp."Minimum Capitalized" then begin
                            EntrNo += 1;
                            DividendPostingBuffer.Init;
                            DividendPostingBuffer."Entry No." := EntrNo;
                            DividendPostingBuffer."Posting Date" := Today;
                            DividendPostingBuffer."Document No." := 'DIV-';
                            DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Savings;
                            DividendPostingBuffer."Account No." := SavingsAccountNo;
                            DividendPostingBuffer.Description := PadStr(DividendEarned + CustMembr."No." + '-' + CustMembr.Name, 50);
                            DividendPostingBuffer."Member No." := CustMembr."No.";
                            DividendPostingBuffer.Amount := -(GrossAmount - DividendInstructionsReco);
                            DividendPostingBuffer."Debit Amount" := 0;
                            DividendPostingBuffer."Credit Amount" := (GrossAmount);
                            DividendPostingBuffer."Loan No" := '';
                            DividendPostingBuffer."Product Type" := SavingsProductID;
                            DividendPostingBuffer."Product Type Name" := PadStr(SavingsProductName, 20);
                            DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                            DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                            if DividendPostingBuffer.Amount <> 0 then
                                DividendPostingBuffer.Insert;

                            EntrNo += 1;
                            DividendPostingBuffer.Init;
                            DividendPostingBuffer."Entry No." := EntrNo;
                            DividendPostingBuffer."Posting Date" := Today;
                            DividendPostingBuffer."Document No." := 'DIV-';
                            DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Savings;
                            DividendPostingBuffer."Account No." := SavingsAccountNo;
                            DividendPostingBuffer.Description := PadStr(TransactionCharge + CustMembr."No." + '-' + CustMembr.Name, 50);
                            DividendPostingBuffer."Member No." := CustMembr."No.";
                            DividendPostingBuffer.Amount := TCharges;
                            DividendPostingBuffer."Debit Amount" := TCharges;
                            DividendPostingBuffer."Credit Amount" := 0;
                            DividendPostingBuffer."Loan No" := '';
                            DividendPostingBuffer."Product Type" := SavingsProductID;
                            DividendPostingBuffer."Product Type Name" := PadStr(SavingsProductName, 20);
                            DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                            DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                            DividendPostingBuffer."Bal. Account Type" := DividendPostingBuffer."bal. account type"::"G/L Account";
                            DividendPostingBuffer."Bal. Account No." := TransactionCharges."G/L Account";
                            if DividendPostingBuffer.Amount <> 0 then
                                DividendPostingBuffer.Insert;



                            EntrNo += 1;
                            DividendPostingBuffer.Init;
                            DividendPostingBuffer."Entry No." := EntrNo;
                            DividendPostingBuffer."Posting Date" := Today;
                            DividendPostingBuffer."Document No." := 'DIV-';
                            DividendPostingBuffer."Account Type" := DividendPostingBuffer."account type"::Savings;
                            DividendPostingBuffer."Account No." := SavingsAccountNo;
                            DividendPostingBuffer.Description := PadStr(ExciseDuty + CustMembr."No." + '-' + CustMembr.Name, 50);
                            DividendPostingBuffer."Member No." := CustMembr."No.";
                            DividendPostingBuffer.Amount := TCharges * (GeneralSetUp."Excise Duty (%)" / 100);
                            DividendPostingBuffer."Debit Amount" := TCharges * (GeneralSetUp."Excise Duty (%)" / 100);
                            DividendPostingBuffer."Credit Amount" := 0;
                            DividendPostingBuffer."Loan No" := '';
                            DividendPostingBuffer."Product Type" := SavingsProductID;
                            DividendPostingBuffer."Product Type Name" := PadStr(SavingsProductName, 20);
                            DividendPostingBuffer."Shortcut Dimension 1 Code" := GlobalDim1;
                            DividendPostingBuffer."Shortcut Dimension 2 Code" := GlobalDim2;
                            DividendPostingBuffer."Bal. Account Type" := DividendPostingBuffer."bal. account type"::"G/L Account";
                            DividendPostingBuffer."Bal. Account No." := GeneralSetUp."Excise Duty G/L";
                            if DividendPostingBuffer.Amount <> 0 then
                                DividendPostingBuffer.Insert;
                            //END;
                        end;

                    end; //OTHER MEMBERS  NOT CAPITALIZING
                         //new now
                    DividendProgression.posted := true;
                    DividendProgression.Modify;
                end;
            until CustMembr.Next = 0;
        end;
        /*diaProgress.CLOSE;*/

        //MESSAGE('Done');

    end;


    procedure PostDividendEarned(Jtemplate: Code[10]; JBatch: Code[10]; PostingDate: Date; DocumentNo: Code[10]; ExtDocumentNo: Code[10])
    var
        DividendPostingBuffer: Record "Dividend Posting Buffer";
        SavingsAccounts: Record "Savings Accounts";
        LoanApps: Record Loans;
        Temp: Record "Banking User Template";
        LineN: Integer;
        GenJLine: Record "Gen. Journal Line";
        AccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        GlobalDim1: Code[10];
        GlobalDim2: Code[10];
        PostingJnl: Codeunit "Journal Posting";
        TransactionType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
    begin
        with DividendPostingBuffer do begin
            repeat
                LineN += 1;
                GenJLine.Init;
                GenJLine."Journal Template Name" := Jtemplate;
                GenJLine."Journal Batch Name" := JBatch;
                GenJLine."Line No." := LineN;
                GenJLine."Posting Date" := PostingDate;
                GenJLine."Document No." := DocumentNo;
                GenJLine."External Document No." := ExtDocumentNo;
                GenJLine."Account Type" := DividendPostingBuffer."Account Type";
                GenJLine.Validate(GenJLine."Account No.", DividendPostingBuffer."Account No.");
                GenJLine.Description := DividendPostingBuffer.Description;
                GenJLine.Validate(GenJLine."Group Code", '');
                GenJLine."Transaction Type" := DividendPostingBuffer."Transaction Type";
                GenJLine.Validate(GenJLine."Loan No", DividendPostingBuffer."Loan No");
                GenJLine.Validate(GenJLine.Amount, DividendPostingBuffer.Amount);
                GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", DividendPostingBuffer."Shortcut Dimension 1 Code");
                GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", DividendPostingBuffer."Shortcut Dimension 2 Code");
                GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                GenJLine.Validate(GenJLine."Bal. Account No.", '');
                if GenJLine.Amount <> 0 then
                    GenJLine.Insert;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.", DividendPostingBuffer."Member No.");
                SavingsAccounts.SetFilter(SavingsAccounts."Loan Disbursement Account", '%1', true);
                if SavingsAccounts.Find('+') then begin
                    if PadStr(DividendPostingBuffer.Description, 15) <> 'Dividend Earned' then begin
                        LineN += 1;
                        GenJLine.Init;
                        GenJLine."Journal Template Name" := Jtemplate;
                        GenJLine."Journal Batch Name" := JBatch;
                        GenJLine."Line No." := LineN;
                        GenJLine."Posting Date" := PostingDate;
                        GenJLine."Document No." := DocumentNo;
                        GenJLine."External Document No." := DividendPostingBuffer."Loan No";
                        GenJLine."Account Type" := Acctype::Savings;
                        GenJLine.Validate(GenJLine."Account No.", SavingsAccounts."No.");
                        GenJLine.Description := DividendPostingBuffer.Description;
                        GenJLine.Validate(GenJLine."Group Code", '');
                        //GenJLine."Transaction Type":=DividendPostingBuffer."Transaction Type";
                        //GenJLine."Loan No":=DividendPostingBuffer."Loan No";
                        GenJLine.Validate(GenJLine.Amount, -DividendPostingBuffer.Amount);
                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", DividendPostingBuffer."Shortcut Dimension 1 Code");
                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", DividendPostingBuffer."Shortcut Dimension 2 Code");
                        GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                        GenJLine.Validate(GenJLine."Bal. Account No.", '');
                        if GenJLine.Amount <> 0 then
                            GenJLine.Insert;
                    end;
                end;
            until DividendPostingBuffer.Next = 0;
        end;
    end;


    procedure CompletePosting(Template: Code[20]; Batch: Code[20])
    var
        GenJLine: Record "Gen. Journal Line";
    begin
        GenJLine.Reset;
        GenJLine.SetRange(GenJLine."Journal Template Name", Template);
        GenJLine.SetRange(GenJLine."Journal Batch Name", Batch);
        if GenJLine.Find('-') then
;
    END;


    procedure getDividendSetup()
    begin
        DividendSetUp.Get;
        DividendSetUp.TestField(DividendSetUp."Start Date");
        DividendSetUp.TestField(DividendSetUp."End Date");

        StartDate := DividendSetUp."Start Date";
        EndDate := DividendSetUp."End Date";
    end;

    local procedure GetDividendInstructions(MemberNo: Code[20])
    var
        DividendInstructions: Record "Dividend Instructions - Member";
    begin
    end;


    procedure generateDivdendsNew(CustMemberNo: Code[20])
    var
        GrossDiv: Decimal;
        WTaxDiv: Decimal;
        NetDiv: Decimal;
        FromDate: Date;
        ToDate: Date;
        EntrNo: Integer;
        diaProgress: Dialog;
        MemberNo: label 'Member No: ';
        MemberName: label 'Name: ';
        intProgress: Integer;
        timProgress: Time;
        intProgressI: Integer;
        intProgressTotal: Integer;
        CustMembr: Record Members;
        SavingsAcc: Record "Savings Accounts";
        GeneratingDividends: label 'Generating Dividend :';
        Counter1: Integer;
        Counter2: Integer;
        GrossDividend: Decimal;
        QualAmount: Decimal;
    begin
        getDividendSetup;

        DividendProgression.Reset;
        DividendProgression.SetRange(DividendProgression."Start Date", StartDate);
        DividendProgression.SetRange("Member No", CustMemberNo);
        if DividendProgression.Find('-') then
            DividendProgression.DeleteAll;

        EntrNo := 1;//609141;
        GrossDiv := 0;
        /*intProgressI := 0;
        diaProgress.OPEN(GeneratingDividends+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);*/
        ProductFactory.SetFilter(ProductFactory."Product Class Type", '%1', ProductFactory."product class type"::Savings);
        ProductFactory.SetFilter(ProductFactory."Dividend Calc. Method", '<>%1', ProductFactory."dividend calc. method"::" ");
        if ProductFactory.Find('-') then begin
            repeat

                /*WITH CustMemb DO BEGIN
                  REPEAT*/
                SavingsAccounts.SetRange(SavingsAccounts."Product Type", ProductFactory."Product ID");
                SavingsAccounts.SetRange("Member No.", CustMemberNo);
                // SavingsAccounts.SETRANGE(Blocked,SavingsAccounts.Blocked::" ");
                if SavingsAccounts.Find('-') then begin
                    intProgressTotal := SavingsAccounts.Count;
                    repeat
                        /*intProgressI +=1;
                          diaProgress.UPDATE(1,intProgressI); */

                        SavingsAcc := SavingsAccounts;
                        YearDateFilter := '..' + Format(EndDate);

                        case ProductFactory."Dividend Calc. Method" of

                            ProductFactory."dividend calc. method"::"Flat Rate":
                                begin
                                    DateFilter := '..' + Format(EndDate);

                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.SetFilter(SavingsAcc."Balance (LCY)", '>0');
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := (ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)";
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";
                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;
                                            */
                                    Blockedacc.Reset;
                                    Blockedacc.SetRange(Blockedacc."Member No.", CustMemberNo);//CustMembr."No.");
                                    Blockedacc.SetFilter(Blockedacc."Loan Disbursement Account", '%1', true);
                                    if Blockedacc.Find('+') then begin
                                        blockstatus := Blockedacc.Blocked;
                                        // MESSAGE('done %1',blockstatus);
                                        // SavingsAccountNo:=Blockedacc."No."; SavingsProductID:=Blockedacc."Product Type"; SavingsProductName:=Blockedacc."Product Name";
                                    end;
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        SavingsAcc."Balance (LCY)", SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        EndDate, StartDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                end;
                            //END OF FLAT RATE INTEREST COMPUTATION

                            ProductFactory."dividend calc. method"::Prorated:
                                begin
                                    Blockedacc.Reset;
                                    Blockedacc.SetRange(Blockedacc."Member No.", CustMemberNo);//CustMembr."No.");
                                    Blockedacc.SetFilter(Blockedacc."Loan Disbursement Account", '%1', true);
                                    if Blockedacc.Find('+') then begin
                                        blockstatus := Blockedacc.Blocked;
                                        //MESSAGE('done %1',blockstatus);
                                        // SavingsAccountNo:=Blockedacc."No."; SavingsProductID:=Blockedacc."Product Type"; SavingsProductName:=Blockedacc."Product Name";
                                    end;
                                    FromDate := StartDate;
                                    YearDateFilter := '..' + Format(EndDate);
                                    ToDate := CalcDate('-1D', StartDate);
                                    DateFilter := '..' + Format(CalcDate('-1D', FromDate));
                                    SavingsAcc.Reset;
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (12 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (12 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        CalcDate('-1D', FromDate), CalcDate('-1D', FromDate), ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := StartDate;
                                    ToDate := CalcDate('1M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.Reset;
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (11 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (11 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";
                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('1M', StartDate);
                                    ToDate := CalcDate('2M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (10 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (10 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := CalcDate('2M', StartDate);
                                    ToDate := CalcDate('3M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (9 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (9 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('3M', StartDate);
                                    ToDate := CalcDate('4M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (8 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (8 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := CalcDate('4M', StartDate);
                                    ToDate := CalcDate('5M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (7 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (7 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, SavingsAcc.Blocked);
                                    FromDate := CalcDate('5M', StartDate);
                                    ToDate := CalcDate('6M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (6 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (6 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := CalcDate('6M', StartDate);
                                    ToDate := CalcDate('7M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (5 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (5 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := CalcDate('7M', StartDate);
                                    ToDate := CalcDate('8M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (4 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (4 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := CalcDate('8M', StartDate);
                                    ToDate := CalcDate('9M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (3 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (3 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := CalcDate('9M', StartDate);
                                    ToDate := CalcDate('10M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (2 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (2 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);
                                    FromDate := CalcDate('10M', StartDate);
                                    ToDate := CalcDate('11M-1D', StartDate);
                                    DateFilter := Format(FromDate) + '..' + Format(ToDate);
                                    SavingsAcc.SetFilter(SavingsAcc."Date Filter", DateFilter);
                                    SavingsAcc.CalcFields(SavingsAcc."Balance (LCY)");
                                    GrossDiv := ((ProductFactory."Interest Rate (Min.)" / 100) * SavingsAcc."Balance (LCY)") * (1 / 12);
                                    QualAmount := SavingsAcc."Balance (LCY)" * (1 / 12);
                                    WTaxDiv := GrossDiv * (ProductFactory."WithHolding Tax" / 100);
                                    NetDiv := GrossDiv - WTaxDiv;
                                    EntrNo += 1;
                                    if CustMembr.Get(SavingsAccounts."Member No.") then
                                        DivPayMode := CustMembr."Dividend Payment Method";

                                    /*
                                    //Withdrawn
                                              SavingsAcc.RESET;
                                              SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                                              SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                                              SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                                              IF SavingsAcc.FIND('-') THEN BEGIN
                                              WTaxDiv:=0;GrossDiv:=0;NetDiv:=0;
                                              END;*/
                                    CreateDividendLines(SavingsAcc."No.", Today, SavingsAcc."Product Type", SavingsAcc."Product Name", SavingsAcc."Member No.",
                                                        QualAmount, SavingsAcc."Balance (LCY)", GrossDiv, WTaxDiv, NetDiv,
                                                        ToDate, FromDate, ProductFactory."Dividend Calc. Method", EntrNo, DivPayMode, blockstatus);//SavingsAcc.Blocked);


                                end;
                        end;/*
        //Withdrawn
                  SavingsAcc.RESET;
                  SavingsAcc.SETFILTER(SavingsAcc."Date Filter",YearDateFilter);
                  SavingsAcc.SETFILTER(SavingsAcc."Balance (LCY)",'<=0');
                  SavingsAcc.CALCFIELDS(SavingsAcc."Balance (LCY)");
                  IF SavingsAcc.FIND('-') THEN BEGIN
                  DividendProgression.RESET;
                  DividendProgression.SETRANGE("Account No",SavingsAcc."No.");
                  DividendProgression.SETRANGE("Processing Date",TODAY);
                  IF DividendProgression.FIND('-')THEN
                    DividendProgression.DELETEALL;
                  END;
                  */
                    until SavingsAccounts.Next = 0;
                end;
            //END OF PRORATED RATE INTEREST COMPUTATION
            /*UNTIL CustMemb.NEXT=0
            END;*/
            until ProductFactory.Next = 0;
        end;
        /*diaProgress.CLOSE;*/

        GenerateDividendPostingEntries(CustMemberNo);
        /*CustMembr.RESET;
        CustMembr.SETCURRENTKEY(CustMembr."No.");
        CustMembr.SETFILTER(CustMembr."No.",DividendProgression."Member No");
        GenerateDividendPostingEntries(CustMembr);*/

    end;
}

