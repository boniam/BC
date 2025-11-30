#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532249 "Loans Top up"
{
    DrillDownPageID = "Loan Top Up";
    LookupPageID = "Loan Top Up";

    fields
    {
        field(1;"Loan No.";Code[20])
        {
            TableRelation = Loans."Loan No.";
        }
        field(2;"Loan Top Up";Code[20])
        {
            TableRelation = Loans."Loan No." where ("Member No."=field("Client Code"),
                                                    Posted=const(true),
                                                    "Outstanding Balance"=filter(>0));

            trigger OnValidate()
            begin
                GenSetup.Get;
                RepaymentMade:=0;
                
                
                if Loans.Get("Loan Top Up") then begin
                 Loantypes.Get(Loans."Loan Product Type");
                   //
                  if LoanApp.Get("Loan No.") then begin
                    LoanTypes2.Get(LoanApp."Loan Product Type");
                    LoanToBridge.Reset;
                    LoanToBridge.SetRange("Product Code",LoanApp."Loan Product Type");
                    LoanToBridge.SetRange("Product To Bridge",Loans."Loan Product Type");
                    if not LoanToBridge.Find('-') then
                      Error(Text001,LoanApp."Loan Product Type",LoanApp."Loan Product Type");
                  end;
                  Loans.CalcFields(Loans."Outstanding Balance",Loans."Outstanding Interest",Loans."Outstanding Bills");
                  /*//Get unposted interest
                    DailyLoansInterestBuffer.RESET;
                    DailyLoansInterestBuffer.SETRANGE("Loan No.","Loan Top Up");
                    DailyLoansInterestBuffer.SETRANGE(Transferred,FALSE);
                    IF DailyLoansInterestBuffer.FIND('-') THEN BEGIN
                      DailyLoansInterestBuffer.CALCSUMS(DailyLoansInterestBuffer."Interest Amount");
                      "Untransfered Interest":=DailyLoansInterestBuffer."Interest Amount";
                    END;
                    */
                "Loan Type":=Loans."Loan Product Type";
                /*IF Loans."Loan Span"=Loans."Loan Span"::"Long Term" THEN BEGIN
                  "Principle Top Up":=Loans."Outstanding Balance"-(Loans.Repayment-(Loans."Outstanding Balance"*Loans.Interest*0.01/12));
                  "Interest Top Up":=(Loans."Outstanding Interest"-(Loans."Outstanding Balance"*Loans.Interest*0.01/12));
                  "One Month Interest":=(Loans."Outstanding Balance"*Loans.Interest*0.01/12);
                  "Monthly Repayment":=Loans.Repayment-(Loans."Outstanding Balance"*Loans.Interest*0.01/12);
                  "Interest Rate":=Loans.Interest;*/
                
                  //to clear Loan as of Outstanding Balance
                if Loans."Loan Span"=Loans."loan span"::"Long Term" then begin
                  "Principle Top Up":=Loans."Outstanding Balance";
                  "Interest Top Up":=Loans."Outstanding Interest";
                  "One Month Interest":=(Loans."Outstanding Balance"*Loans.Interest*0.01/12);
                  "Monthly Repayment":=Loans.Repayment-(Loans."Outstanding Balance"*Loans.Interest*0.01/12);
                  "Interest Rate":=Loans.Interest;
                  //MESSAGE(FORMAT("Interest Top Up"));
                  //MESSAGE(FORMAT("Interest Top Up"));
                  //MESSAGE(FORMAT(Loans."Outstanding Interest"));
                  if "Interest Top Up"<=0 then begin
                    "Principle Top Up":=Loans."Outstanding Balance";
                   // "Principle Top Up":=Loans."Outstanding Balance"-Loans.Repayment;
                
                    "Interest Top Up":=0;
                  end;
                end else begin
                  "Principle Top Up":=Loans."Outstanding Balance";
                  "Interest Top Up":=Loans."Outstanding Interest";
                  "Monthly Repayment":=Loans.Repayment;
                end;
                "Outstanding Bill":=Loans."Outstanding Bills";
                "Outstanding Balance":=Loans."Outstanding Balance";
                
                "Loan Span":=Loans."Loan Span";
                
                
                //Check re-application period
                if Format(Loantypes."Min. Re-application Period")<>'' then
                EndDate:=CalcDate(Loantypes."Min. Re-application Period",Loans."Repayment Start Date");
                RepaymentSchedule.Reset;
                RepaymentSchedule.SetRange(RepaymentSchedule."Loan No.","Loan Top Up");
                RepaymentSchedule.SetRange(RepaymentSchedule."Repayment Date",0D,EndDate);
                if RepaymentSchedule.Find('-') then begin
                  RepaymentSchedule.CalcSums(RepaymentSchedule."Principal Repayment");
                end;
                
                //Get the difference if past schedule
                RepaymentMade:=Loans."Approved Amount"-Loans."Outstanding Balance";
                if RepaymentMade<RepaymentSchedule."Principal Repayment" then
                  "Additional Top Up Commission":=true;
                
                
                
                
                
                
                Validate("Principle Top Up");
                
                
                "Total Top Up":="Principle Top Up" +"Interest Top Up";
                "Monthly Repayment":=Loans.Repayment;
                "Loan Account":=Loans."Loan Account";
                Commision:= GetCommission;
                 end;

            end;
        }
        field(3;"Client Code";Code[20])
        {
        }
        field(4;"Loan Type";Code[20])
        {
        }
        field(5;"Principle Top Up";Decimal)
        {

            trigger OnValidate()
            begin

                // Loans.RESET;
                // Loans.SETRANGE(Loans."Loan No.","Loan Top Up");
                // IF Loans.FIND('-') THEN BEGIN
                // Loans.CALCFIELDS(Loans."Outstanding Balance");
                // //IF "Principle Top Up" > Loans."Outstanding Balance" THEN
                // //ERROR('Amount cannot be greater than the loan oustanding balance.');
                // "Interest Top Up":="Principle Top Up"*(Loans.Interest/100);
                // END;
                Commision:= GetCommission;
                if LoanApp.Get("Loan No.") then begin
                "Total Top Up":="Principle Top Up" +"Interest Top Up";
                  if LoanApp.Status<>LoanApp.Status::Approved then begin
                NetAmt:=0;
                NetAmt:=LoansProcess.ComputeCharges(LoanApp."Approved Amount",LoanApp."Loan Product Type",LoanApp."Loan No.",0);
                //MESSAGE(FORMAT(NetAmt));
                if NetAmt-"Total Top Up"<=0 then
                  Error(Text003);
                end;
                end;
            end;
        }
        field(6;"Interest Top Up";Decimal)
        {

            trigger OnValidate()
            begin
                "Total Top Up":="Principle Top Up" +"Interest Top Up"+Commision;

                Loans.Reset;
                Loans.SetRange(Loans."Loan No.","Loan Top Up");
                if Loans.Find('-') then begin
                Loans.CalcFields(Loans."Outstanding Interest");
                if "Principle Top Up" < Loans."Outstanding Balance" then
                Error('Amount cannot be greater than the interest due.');
                end;
            end;
        }
        field(7;"Total Top Up";Decimal)
        {
        }
        field(8;"Monthly Repayment";Decimal)
        {
        }
        field(9;"Interest Paid";Decimal)
        {
        }
        field(10;"Outstanding Balance";Decimal)
        {
            FieldClass = Normal;
        }
        field(11;"Interest Rate";Decimal)
        {
        }
        field(12;"ID. NO";Code[20])
        {
        }
        field(13;Commision;Decimal)
        {
        }
        field(14;"One Month Interest";Decimal)
        {
        }
        field(15;"Insurance rebate";Decimal)
        {
        }
        field(16;"Loan Account";Code[20])
        {
        }
        field(17;"Outstanding Bill";Decimal)
        {
        }
        field(18;"Additional Top Up Commission";Boolean)
        {
        }
        field(19;"Loan Span";Option)
        {
            OptionCaption = ' ,Short Term,Long Term';
            OptionMembers = " ","Short Term","Long Term";
        }
        field(20;"Untransfered Interest";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Loan No.","Client Code","Loan Top Up")
        {
            Clustered = true;
            SumIndexFields = "Total Top Up","Principle Top Up";
        }
        key(Key2;"Principle Top Up")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Loan Top Up","Client Code","Principle Top Up","Interest Top Up",Commision)
        {
        }
    }

    trigger OnDelete()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text002,LoanApp.Status);
        end;
    end;

    trigger OnInsert()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text002,LoanApp.Status);
        end;
    end;

    trigger OnModify()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text002,LoanApp.Status);
        end;
    end;

    trigger OnRename()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text002,LoanApp.Status);
        end;
    end;

    var
        Loans: Record Loans;
        Loantypes: Record "Product Factory";
        Interest: Decimal;
        Cust: Record Members;
        RepaymentSchedule: Record "Loan Repayment Schedule";
        ExpectedRepayment: Decimal;
        RepaymentMade: Decimal;
        ExpectedInterest: Decimal;
        InterestPaid: Decimal;
        InterestArrears: Decimal;
        Count1: Integer;
        GenSetup: Record "Credit Nos. Series";
        RemainingPeriod: Decimal;
        IntBal: Decimal;
        LoanApp: Record Loans;
        DateFilter: Text;
        InstallPaid: Integer;
        InsureReabate: Decimal;
        NoOfMonths: Integer;
        NoOfInstallments: Integer;
        HalfNoOfInstallments: Decimal;
        TotalExpeInt: Decimal;
        Insurance: Decimal;
        LoanServ: Record Loans;
        ProdCharges: Record "Loan Product Charges";
        EndDate: Date;
        DailyLoansInterestBuffer: Record "Daily Loans Interest Buffer";
        LoanTypes2: Record "Product Factory";
        LoanToBridge: Record "Loan Products to Bridge";
        Text001: label 'This product %1 is not allowed for offset by %2';
        Text002: label 'Loan is already %1 and cannot modify';
        NetAmt: Decimal;
        LoansProcess: Codeunit "Loans Process";
        Text003: label 'The approved amount is not sufficient to clear this loan';

    local procedure GetCommission(): Decimal
    var
        PCharges: Record "Loan Product Charges";
        Amt: Decimal;
        MainProduct: Record "Product Factory";
        MainLoan: Record Loans;
    begin
        Amt:=0;
        GenSetup.Get;
        
        //IF GenSetup."Loan Top Up Commission Type" = GenSetup."Loan Top Up Commission Type"::Single THEN BEGIN
        
        Loans.Get("Loan Top Up");
        Loantypes.Get(Loans."Loan Product Type");
        MainLoan.Get("Loan No.");
        MainProduct.Get(MainLoan."Loan Product Type");
        
        //IF MainProduct."TopUp Comm. Condition" = MainProduct."TopUp Comm. Condition"::"Commission on Same Product Only" THEN
        //IF MainProduct."Product ID" <> Loantypes."Product ID" THEN
        //    EXIT(0);
        
        PCharges.Reset;
        PCharges.SetRange(PCharges."Product Code",Loantypes."Product ID");
        PCharges.SetRange(PCharges."Charge Type",PCharges."charge type"::"Top up");
        if PCharges.Find('-') then begin
            repeat
                PCharges.TestField(PCharges."Charges G_L Account");
        
                if (PCharges."Charge Method"=PCharges."charge method"::"% of Amount") and (PCharges."Charging Option"=PCharges."charging option"::"On Approved Amount") then begin
                    Amt:=(Loans."Approved Amount"* (PCharges.Percentage/100));
                end else if (PCharges."Charge Method"=PCharges."charge method"::"% of Amount") and (PCharges."Charging Option"=PCharges."charging option"::"On Net Amount") then begin
                    Amt:=(("Principle Top Up"+"Interest Top Up"/*+"Penalty Top UP"+"Appraisal Top Up"*/) * (PCharges.Percentage/100))
                end else
                    Amt:=PCharges."Charge Amount";
        
            until PCharges.Next = 0;
        end;
        
        Amt := ROUND(Amt,0.001,'=');
        //END;
        
        exit(Amt);

    end;
}
