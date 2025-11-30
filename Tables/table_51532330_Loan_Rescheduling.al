#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532330 "Loan Rescheduling"
{

    fields
    {
        field(1;"No.";Code[20])
        {

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                  NoSetup.Get();
                  NoSeriesMgt.TestManual(NoSetup."Advice No.");
                  "No. Series" := '';
                  end;

            end;
        }
        field(2;"Member No.";Code[20])
        {
            TableRelation = Members."No.";

            trigger OnValidate()
            begin
                if Mem.Get("Member No.") then begin
                "Member Name":=Mem."First Name"+' '+Mem."Second Name"+' '+Mem."Last Name";
                end;
            end;
        }
        field(3;"Member Name";Text[50])
        {
            Editable = false;
        }
        field(4;"Loan No.";Code[20])
        {
            TableRelation = Loans."Loan No." where ("Member No."=field("Member No."),
                                                    "Outstanding Balance"=filter(>0));

            trigger OnValidate()
            begin
                RemInstallments:=0;
                if Loan.Get("Loan No.") then begin
                   Loan.CalcFields(Loan."Outstanding Balance",Loan."Outstanding Interest");
                   "Outstanding Balance":=Loan."Outstanding Balance";
                   "Outstanding Interest":=Loan."Outstanding Interest";
                   "Old Amortised":=Loan.Repayment;
                   "Account No.":=Loan."Loan Account";
                    "Recovery Mode":=Loan."Recovery Mode";
                   "Original Installments":=Loan.Installments;
                   "Interest Rate":=Loan.Interest;
                
                   if ProdF.Get(Loan."Loan Product Type") then
                     "Maximun Installments":=ProdF."Ordinary Default Intallments";
                
                
                   PaymentMethodsApplication.Reset;
                   PaymentMethodsApplication.SetRange("Loan No.",Loan."Loan No.");
                   if PaymentMethodsApplication.Find('-') then
                     PaymentMethodsApplication.DeleteAll;
                
                   PaymentMethods.Reset;
                   PaymentMethods.SetRange("Loan No.",Loan."Loan No.");
                   if PaymentMethods.Find('-') then begin
                     repeat
                        PaymentMethodsApplication.Init;
                        PaymentMethodsApplication."Loan No.":=PaymentMethods."Loan No.";
                        PaymentMethodsApplication."Payment Method":=PaymentMethods."Payment Method";
                        PaymentMethodsApplication."Member No.":="Member No.";
                        PaymentMethodsApplication.Amount:=PaymentMethods.Amount;
                        PaymentMethodsApplication."Reschedule No":="No.";
                        PaymentMethodsApplication.Insert;
                    until PaymentMethods.Next=0;
                    end else begin
                        /*PaymentMethodsApplication.INIT;
                        PaymentMethodsApplication."Loan No.":=PaymentMethods."Loan No.";
                        PaymentMethodsApplication."Payment Method":=PaymentMethods."Payment Method";
                        PaymentMethodsApplication."Member No.":="Member No.";
                        PaymentMethodsApplication.Amount:=PaymentMethods.Amount;
                        PaymentMethodsApplication."Reschedule No":="No.";
                        PaymentMethodsApplication.INSERT;*/
                      end;
                
                // Check schedule details
                   LoanSched.Reset;
                   LoanSched.SetRange(LoanSched."Loan No.","Loan No.");
                   LoanSched.SetRange(LoanSched."Repayment Date",Today,99991230D);
                   if LoanSched.Find('-') then begin
                     RemInstallments:=LoanSched.Count;
                     "Remaining Installments":=RemInstallments;
                     end;
                   end else begin
                     end;

            end;
        }
        field(5;"Outstanding Balance";Decimal)
        {
            Editable = false;
        }
        field(6;"Outstanding Interest";Decimal)
        {
            Editable = false;
        }
        field(7;Rescheduled;Boolean)
        {
            Editable = false;
        }
        field(8;"Remaining Installments";Integer)
        {
            Editable = false;
        }
        field(9;"New Installments";Integer)
        {
            Editable = false;

            trigger OnValidate()
            begin

                PastInstallments:=0;
                if "Original Installments"="Maximun Installments" then begin
                  if "New Installments">"Remaining Installments" then
                    Error(Txt0001);
                    end else begin
                      PastInstallments:="Original Installments"-"Remaining Installments";
                    if "New Installments"+PastInstallments>"Maximun Installments" then
                      Error(Txt0002);
                end;

            end;
        }
        field(10;Status;Option)
        {
            Editable = false;
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(11;"Old Amortised";Decimal)
        {
            Editable = false;
        }
        field(12;"New Amortised";Decimal)
        {

            trigger OnValidate()
            begin
                /*    IF Loans."Interest Calculation Method"=Loans."Interest Calculation Method"::Amortised THEN BEGIN
                      Loans.CALCFIELDS("Outstanding Balance");
                      InstallmentsNew:="Outstanding Balance"/"New Amortised";
                
                      Loans.TESTFIELD(Loans.Interest);
                      TESTFIELD("Requested Installments");
                
                    END;
                
                    */
                    TestField("Rescheduling Date");
                    GetInstallments;

            end;
        }
        field(13;"Account No.";Code[20])
        {
            Editable = false;
        }
        field(14;"Original Installments";Integer)
        {
            Editable = false;
        }
        field(15;"Maximun Installments";Integer)
        {
            Editable = false;
        }
        field(16;"Rescheduling Date";Date)
        {
        }
        field(17;"No. Series";Code[10])
        {
        }
        field(45;"Responsibility Center";Code[10])
        {
            Editable = false;
            TableRelation = "Responsibility CenterBR";
        }
        field(46;"Requested Repaymet";Decimal)
        {
        }
        field(49;"Recovery Mode";Option)
        {
            OptionCaption = ' ,Checkoff,Salary,Dividend,Fixed Deposit,Internal STO, External STO';
            OptionMembers = " ",Checkoff,Salary,Dividend,"Fixed Deposit","Internal STO"," External STO";
        }
        field(50;"Interest Rate";Decimal)
        {

            trigger OnValidate()
            begin
                    if "New Amortised">0 then GetInstallments;
            end;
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

    trigger OnInsert()
    begin
        if "No."= '' then begin
          NoSetup.Get();
          NoSetup.TestField(NoSetup."Advice No.");
          NoSeriesMgt.InitSeries(NoSetup."Advice No.",xRec."No.",0D,"No.","No. Series");

        end;
        if UserSet.Get(UserId) then begin
        "Responsibility Center":=UserSet."Shortcut Dimension 3 Code";
        end;
    end;

    var
        NoSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Mem: Record Members;
        RemInstallments: Integer;
        Loan: Record Loans;
        ProdF: Record "Product Factory";
        LoanSched: Record "Loan Repayment Schedule";
        PastInstallments: Integer;
        Txt0001: label 'It cannot exceed the maximum installments defined for this product';
        Txt0002: label 'It cannot exceed the maximum installments defined for this product';
        Loans: Record Loans;
        InstallmentsNew: Decimal;
        LoansR: Record Loans;
        LoanAmount: Decimal;
        InterestRate: Decimal;
        RepayPeriod: Integer;
        LBalance: Decimal;
        RunDate: Date;
        InstalNo: Decimal;
        RepayInterval: DateFormula;
        TotalMRepay: Decimal;
        LInterest: Decimal;
        LPrincipal: Decimal;
        RepayCode: Code[40];
        GrPrinciple: Integer;
        GrInterest: Integer;
        QPrinciple: Decimal;
        QCounter: Integer;
        InPeriod: DateFormula;
        InitialInstal: Integer;
        InitialGraceInt: Integer;
        LoanRepaymentSchedule: Record "Loan Repayment Schedule";
        LoanApp: Record Loans;
        PartialSched: Record "Partial Disbursement Schedule";
        Text0003: label 'This reschedule more than the initial insatllment, Do you wish to continue?';
        UserSet: Record "User Setup";
        PaymentMethodsApplication: Record "Payment Methods Application";
        PaymentMethods: Record "Payment Methods";
        CreditAccounts: Record "Credit Accounts";

    local procedure GetInstallments()
    begin
        Loans.Reset;
        Loans.SetRange("Loan No.","Loan No.");
        if  Loans.Find('-') then begin
            LoanRepaymentSchedule.Reset;
            //LoanRepaymentSchedule.SETRANGE("Repayment Date",TODAY,99993012D);
            LoanRepaymentSchedule.SetRange("Loan No.",Loans."Loan No.");
            //LoanRepaymentSchedule.SETRANGE("Reset Schedule",TRUE);
            if LoanRepaymentSchedule.Find('-') then
              LoanRepaymentSchedule.DeleteAll;

            Loans.CalcFields("Outstanding Balance","Outstanding Interest");
            LoanAmount:=Loans."Outstanding Balance";
            InterestRate:=Loans.Interest;
            LBalance:=Loans."Outstanding Balance";//LoansR."Approved Amount";
            RunDate:="Rescheduling Date";
            repeat
            InstalNo:=InstalNo+1;


            //Repayment Frequency
            if Loans."Repayment Frequency"=Loans."repayment frequency"::Daily then
            RunDate:=CalcDate('1D',RunDate)
            else if Loans."Repayment Frequency"=Loans."repayment frequency"::Weekly then
            RunDate:=CalcDate('1W',RunDate)
            else if Loans."Repayment Frequency"=Loans."repayment frequency"::Monthly then
            RunDate:=CalcDate('1M',RunDate)
            else if Loans."Repayment Frequency"=Loans."repayment frequency"::Quarterly then
            RunDate:=CalcDate('1Q',RunDate) else
              RunDate:=CalcDate('1M',RunDate);
            //Repayment Frequency

            if Loans."Interest Calculation Method"=Loans."interest calculation method"::Amortised then begin
            //Loans.TESTFIELD(Loans.Interest);
            TestField("New Amortised");
            TotalMRepay:="New Amortised";//ROUND((InterestRate/1200) / (1 - POWER((1 +(InterestRate/1200)),- (RepayPeriod))) * (LoanAmount),0.0001,'>');
            if Rec."Interest Rate">0 then
            LInterest:=ROUND(LBalance / 1200 * Rec."Interest Rate",0.0001,'>');
            LPrincipal:=TotalMRepay-LInterest;

            //Update Reschedule
            Loans.Repayment:=LInterest + LPrincipal;

            end;

            if Loans."Interest Calculation Method"=Loans."interest calculation method"::"Straight Line" then begin
            //Loans.TESTFIELD(Loans.Interest);
            TestField("New Installments");
            LPrincipal:=LoanAmount/RepayPeriod;
            if Rec."Interest Rate">0 then
            LInterest:=(Rec."Interest Rate"/1200)*LoanAmount;

            //Update Reschedule
            Loans.Repayment:=LPrincipal;

            end;

            if Loans."Interest Calculation Method"=Loans."interest calculation method"::"Reducing Balance" then begin
          //  Loans.TESTFIELD(Loans.Interest);
            TestField("New Amortised");
            LPrincipal:="New Amortised";//LoanAmount/RepayPeriod;
            if Rec."Interest Rate">0 then
            LInterest:=(Rec."Interest Rate"/1200)*LBalance;

            //Update Reschedue
            Loans.Repayment:= LPrincipal;
            end;

            if Loans."Interest Calculation Method"=Loans."interest calculation method"::"Reducing Flat" then begin
            Loans.TestField(Loans.Repayment);
            if LBalance < Loans.Repayment then
            LPrincipal:=LBalance
            else
            LPrincipal:=Loans.Repayment;
            LInterest:=Loans.Interest;

            //Update Reschedule
            Loans.Repayment:=LPrincipal;

            end;
            //Loop the Balance
            LBalance:=LBalance-LPrincipal;

            Evaluate(RepayCode,Format(InstalNo));


            LoanRepaymentSchedule.Init;
            LoanRepaymentSchedule."Repayment Code":=RepayCode;
            LoanRepaymentSchedule."Loan No.":=Loans."Loan No.";
            LoanRepaymentSchedule."Loan Amount":="Outstanding Balance";
            LoanRepaymentSchedule."Instalment No":=InstalNo;
            LoanRepaymentSchedule."Repayment Date":=RunDate;
            LoanRepaymentSchedule."Member No.":="Member No.";
            LoanRepaymentSchedule."Loan Category":=Loans."Loan Product Type";
            LoanRepaymentSchedule."Monthly Repayment":=LInterest + LPrincipal;
            LoanRepaymentSchedule."Monthly Interest":=LInterest;
            LoanRepaymentSchedule."Principal Repayment":=LPrincipal;
            LoanRepaymentSchedule."Reset Doc No.":="No.";
            LoanRepaymentSchedule."Reset Schedule":=true;
            LoanRepaymentSchedule.Insert;
            until LBalance < 1;

          if CreditAccounts.Get(Loans."Loan Account") then begin
            if ProdF.Get(CreditAccounts."Product Type") then begin
              if ProdF."Nature of Loan Type"<>ProdF."nature of loan type"::Defaulter then
                if "Original Installments"<InstalNo then
                  if not Confirm (Text0003) then Error('Process terminated');
              end;
            end;

          "New Installments":=InstalNo;

          //Loans."New No. of Installment":=InstalNo;

          //MESSAGE('%1',InstalNo);
          Modify;
          end;
    end;
}
