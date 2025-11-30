#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532134 "PR Employee Transactions"
{
    DataCaptionFields = "Employee Code";

    fields
    {
        field(1; "Employee Code"; Code[30])
        {
            TableRelation = "HR Employees"."No.";
        }
        field(2; "Transaction Code"; Code[30])
        {
            TableRelation = "prTransaction Codes"."Transaction Code";

            trigger OnValidate()
            begin

                EmployeeTrans.Reset;
                EmployeeTrans.SetRange(EmployeeTrans."Transaction Code", "Transaction Code");
                EmployeeTrans.SetRange(EmployeeTrans."Employee Code", "Employee Code");
                EmployeeTrans.SetRange(EmployeeTrans."Period Month", "Period Month");
                EmployeeTrans.SetRange(EmployeeTrans."Period Year", "Period Year");
                if EmployeeTrans.Find('-') then begin
                    Error('Transaction Code [ %1 ] has already been assigned to Staff no [ %2 ]', "Transaction Code", "Employee Code");
                end;


                Transcode.Reset;
                Transcode.SetRange(Transcode."Transaction Code", "Transaction Code");
                if Transcode.Find('-') then begin
                    "Transaction Name" := Transcode."Transaction Name";
                end;
                //1/3 rule
                Transcode.Reset;
                Transcode.SetRange(Transcode."Transaction Code", "Transaction Code");
                if Transcode.Find('-') then begin
                    if Transcode."Transaction Type" = Transcode."transaction type"::Deduction then begin
                        //to prevent employee transactions from going below the 1/3 basic pay
                        TotalAmount := 0;
                        objPeriod.Reset;
                        objPeriod.SetRange(objPeriod.Closed, false);
                        if objPeriod.Find('-') then begin
                            CurrPeriod := objPeriod."Date Opened";
                        end;

                        SalCard.Reset;
                        SalCard.SetRange(SalCard."Employee Code", "Employee Code");
                        if SalCard.Find('-') then begin
                            Transcode.Reset;
                            Transcode.SetRange(Transcode."Transaction Type", Transcode."transaction type"::Deduction);
                            begin
                                repeat
                                    EmployeeTrans.Reset;
                                    EmployeeTrans.SetRange(EmployeeTrans."Employee Code", "Employee Code");
                                    EmployeeTrans.SetRange(EmployeeTrans."Transaction Code", Transcode."Transaction Code");
                                    EmployeeTrans.SetRange(EmployeeTrans."Payroll Period", CurrPeriod);
                                    if EmployeeTrans.Find('-') then
                                        repeat
                                            TotalAmount += EmployeeTrans.Amount
                                        until EmployeeTrans.Next = 0;


                                until Transcode.Next = 0;
                                TotalAmount += Amount
                            end;

                            // IF TotalAmount>SalCard."1/3 Basic" THEN
                            //ERROR('Total deductions must not be more than 1/3 of basic pay %1',SalCard."1/3 Basic");
                        end;
                    end;
                end;



                //Allowances based on job grades
                HREmp.Reset;
                HREmp.SetRange(HREmp."No.", "Employee Code");
                if HREmp.Find('-') then begin
                    PRAllowances.Reset;
                    PRAllowances.SetRange(PRAllowances."Transaction Code", "Transaction Code");
                    PRAllowances.SetRange("Job Grade", HREmp.Grade);
                    if PRAllowances.Find('-') then begin
                        Message('HR IS %1, PR IS %2', HREmp.Grade, PRAllowances."Job Grade");
                        Amount := PRAllowances.Amount;
                    end
                end;






                //Consume checkoff loan amounts from loans
                Transcode.Reset;
                Transcode.SetRange(Transcode."Transaction Code", "Transaction Code");
                Transcode.SetRange(Transcode."Is HR Loan", true);
                if Transcode.Find('-') then begin
                    HREmp.Reset;
                    HREmp.SetRange(HREmp."No.", "Employee Code");
                    if HREmp.Find('-') then begin
                        Members.Reset;
                        Members.SetRange(Members."Payroll/Staff No./Farm No.", HREmp."No.");
                        if Members.Find('-') then begin
                            Loans.Reset;
                            Loans.SetRange(Loans."Member No.", Members."No.");
                            Loans.SetRange(Loans.Status, Loans.Status::Approved);
                            // Loans.SETRANGE(Loans."Loan Product Type",'902');
                            Loans.SetRange(Loans."Loan Product Type", Transcode."Transaction Code");
                            Loans.SetCurrentkey("Disbursement Date");
                            // Loans.SETRANGE(Loans."Loan No.",'L204752');
                            //Loans.CALCFIELDS("Outstanding Balance");
                            if Loans.Find('+') then
                                Message(Loans."Loan No.", '%1', Loans."Outstanding Balance");


                            begin
                                PayMethods.Reset;
                                PayMethods.SetRange(PayMethods."Loan No.", Loans."Loan No.");
                                PayMethods.SetRange(PayMethods."Payment Method", PayMethods."payment method"::Checkoff);
                                PayMethods.SetFilter(Amount, '<>%1', 0);
                                if PayMethods.Find('-') then
                                    Message(Format(PayMethods.Amount));
                                Amount := PayMethods.Amount / Loans.Installments;
                                Balance := PayMethods.Amount;
                                "Loan Number" := Loans."Loan No.";
                                "#of Repayments" := Loans.Installments;

                            end
                        end
                    end
                end
            end;
        }
        field(3; "Transaction Name"; Text[100])
        {
        }
        field(4; Amount; Decimal)
        {
        }
        field(5; Balance; Decimal)
        {

            trigger OnValidate()
            begin
                "#of Repayments" := 0;
                //IF (Balance > 0) AND ("#of Repayments" > 0) THEN
                //Amount:=Balance/"#of Repayments"
            end;
        }
        field(6; "Original Amount"; Decimal)
        {
        }
        field(7; "Period Month"; Integer)
        {
        }
        field(8; "Period Year"; Integer)
        {
        }
        field(9; "Payroll Period"; Date)
        {
            TableRelation = "PR Payroll Periods"."Date Opened";
        }
        field(10; "#of Repayments"; Integer)
        {

            trigger OnValidate()
            begin
                if (Balance > 0) and ("#of Repayments" > 0) then
                    Amount := Balance / "#of Repayments"
            end;
        }
        field(11; Membership; Code[10])
        {
            TableRelation = "prInstitutional Membership"."Institution No";
        }
        field(12; "Reference No"; Text[100])
        {
        }
        field(13; integera; Integer)
        {
        }
        field(14; "Employer Amount"; Decimal)
        {
        }
        field(15; "Employer Balance"; Decimal)
        {
        }
        field(16; "Stop for Next Period"; Boolean)
        {
        }
        field(17; "Amortized Loan Total Repay Amt"; Decimal)
        {
        }
        field(18; "Start Date"; Date)
        {
        }
        field(19; "End Date"; Date)
        {
        }
        field(20; "Loan Number"; Code[20])
        {
            TableRelation = Loans."Loan No." where("Staff No" = field("Employee Code"),
                                                    "Outstanding Balance" = filter(> 0));

            trigger OnValidate()
            begin
                if Loans.Get("Loan Number") then begin
                    Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                    "Loan Interest Rate" := Loans.Interest;
                    Balance := Loans."Outstanding Balance";
                    "Original Amount" := Loans."Approved Amount";
                    "#of Repayments" := Loans.Installments;
                    //IF Loans."Loan No."='11667912140-4' THEN BEGIN
                    if Loans."Loan Principle Repayment" <> 0 then
                        Amount := ROUND((Abs(Loans."Loan Principle Repayment") + Abs(Loans."Outstanding Interest")), 0.05, '>') else
                        Amount := ROUND((Abs(Loans."Approved Amount" / Loans.Installments) + Abs(Loans."Outstanding Interest")), 0.05, '>');
                    //Message('Princ %1 and Int %2',Loans."Loan Principle Repayment",Loans."Outstanding Interest");
                    //END;
                    if (Loans."Outstanding Balance" + Loans."Outstanding Interest") < Amount then Amount := Loans."Outstanding Balance" + Loans."Outstanding Interest";
                    "Amortized Loan Total Repay Amt" := Amount;//Loans.Repayment;
                                                               //Amount:=Loans.Repayment;
                end else begin
                    "Loan Interest Rate" := Loans.Interest;
                    Balance := 0;
                    "Original Amount" := Loans."Approved Amount";
                    "#of Repayments" := Loans.Installments;
                    //IF Loans."Loan No."='11667912140-4' THEN BEGIN
                    if Loans."Loan Principle Repayment" <> 0 then
                        Amount := 0/*ROUND((ABS(Loans."Loan Principle Repayment")+ABS(Loans."Outstanding Interest")),0.05,'>')*/ else
                        Amount := 0;//ROUND((ABS(Loans."Approved Amount"/Loans.Installments)+ABS(Loans."Outstanding Interest")),0.05,'>');
                                    //Message('Princ %1 and Int %2',Loans."Loan Principle Repayment",Loans."Outstanding Interest");
                                    //END;
                    "Amortized Loan Total Repay Amt" := 0;//Amount;//Loans.Repayment;
                                                          //Amount:=Loans.Repayment;
                end;

            end;
        }
        field(21; "Payroll Code"; Code[20])
        {
            TableRelation = "prPayroll Type";
        }
        field(22; "No of Units"; Decimal)
        {

            trigger OnValidate()
            begin
                //Amount:="No of Units"*Amount;




                Transcode.Reset;
                Transcode.SetRange(Transcode."Transaction Code", '910');
                if Transcode.Find('-') then begin
                    SalCard.Reset;
                    SalCard.SetRange(SalCard."Employee Code", "Employee Code");
                    if SalCard.Find('-') then begin
                        Amount := (("No of Units" / 176) * SalCard."Basic Pay");
                    end;
                end;




                Transcode.Reset;
                Transcode.SetRange(Transcode."Transaction Code", '919');
                if Transcode.Find('-') then begin
                    EmployeeTrans.Reset;
                    EmployeeTrans.SetRange(EmployeeTrans."Employee Code", "Employee Code");
                    EmployeeTrans.SetRange(EmployeeTrans."Transaction Code", '027');
                    if EmployeeTrans.Find('-') then begin
                        Amount := (("No of Units" / 176) * EmployeeTrans.Amount);
                    end;
                end;


                //transport non taxable calculation
                Transcode.Reset;
                Transcode.SetRange(Transcode."Transaction Code", "Transaction Code");
                Transcode.SetRange(Transcode."IsCoop/LnRep", true);
                if Transcode.Find('-') then begin
                    VitalSetup.Reset;
                    VitalSetup.Get;
                    //Mandatory fields
                    VitalSetup.TestField(VitalSetup."Transport Non Taxable rate");
                    if VitalSetup.Find('-') then begin
                        Amount := "No of Units" * VitalSetup."Transport Non Taxable rate";
                    end
                end;
            end;
        }
        field(23; Suspended; Boolean)
        {
        }
        field(24; "Entry No"; Integer)
        {
            AutoIncrement = false;
        }
        field(38; "IsCoop/LnRep"; Boolean)
        {
            CalcFormula = lookup("prTransaction Codes"."IsCoop/LnRep" where("Transaction Code" = field("Transaction Code")));
            Description = 'to be able to report the different coop contributions -Dennis';
            FieldClass = FlowField;
        }
        field(39; EmployeePostingG; Code[20])
        {
            CalcFormula = lookup("HR Employees"."Posting Group" where("No." = field("Employee Code")));
            FieldClass = FlowField;
        }
        field(40; grants; Code[20])
        {
        }
        field(41; Stopped; Boolean)
        {
        }
        field(42; "Subledger Account"; Code[10])
        {
            TableRelation = if (Subledger = filter(Vendor)) Vendor."No." where(Blocked = filter(<> All))
            else if (Subledger = const(Customer)) Customer."No." where(Blocked = filter(<> All));
        }
        field(43; Subledger; Option)
        {
            OptionCaption = ' ,Customer,Vendor';
            OptionMembers = " ",Customer,Vendor;
        }
        field(44; "Sacco loan"; Boolean)
        {
        }
        field(45; "Sacco share"; Boolean)
        {
        }
        field(47; "Loan Interest Rate"; Decimal)
        {
        }
        field(48; "Exempt from Interest"; Boolean)
        {

            trigger OnValidate()
            begin
                /*
                if not "Exempt from Interest" then
                begin
                    if Confirm('Disable Staff No [ %1 ] from paying Interest on this Transaction Code [ %2 - %3? ]',false
                                  ,"Employee Code","Transaction Code","Transaction Name") = true then
                    begin
                        "Exempt from Interest":=true;
                    end else
                    begin
                        error('Aborted');
                    end;
                end else
                begin
                    if Confirm('Enalbe Staff No [ %1 ] to pay Interest on this Transaction Code [ %2 - %3? ]',false
                                  ,"Employee Code","Transaction Code","Transaction Name") = true then
                    begin
                        "Exempt from Interest":=true;
                    end else
                    begin
                        error('Aborted');
                    end;
                
                end;
                 */

            end;
        }
        field(49; Grade; Code[20])
        {
            CalcFormula = lookup("HR Employees".Grade where("No." = field("Employee Code")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Employee Code", "Transaction Code", "Period Month", "Period Year", "Payroll Period", "Reference No")
        {
            Clustered = true;
            SumIndexFields = Amount;
        }
        key(Key2; "Employee Code", "Transaction Code", "Period Month", "Period Year", Suspended)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Error('You can not Delete transactions');
    end;

    var
        CurrPeriod: Date;
        TotalAmount: Decimal;
        Transcode: Record "prTransaction Codes";
        EmployeeTrans: Record "PR Employee Transactions";
        MonthName: Text[100];
        SalCard: Record "PR Salary Card";
        CurrentYr: Integer;
        objPeriod: Record "PR Payroll Periods";
        PRAllowances: Record "PR Employee Allowances";
        HREmp: Record "HR Employees";
        PayMethods: Record "Payment Methods";
        Members: Record Members;
        Loans: Record Loans;
        VitalSetup: Record "PR Vital Setup Info";
}
