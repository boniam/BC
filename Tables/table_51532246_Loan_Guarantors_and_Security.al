#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532246 "Loan Guarantors and Security"
{
    DrillDownPageID = "Loan Guarantors and Security";
    LookupPageID = "Loan Guarantors and Security";

    fields
    {
        field(1;"Loan No";Code[20])
        {
            NotBlank = true;
            TableRelation = Loans."Loan No.";
        }
        field(2;"Savings Account No./Member No.";Code[20])
        {
            TableRelation = if ("Guarantor Type"=const(Guarantor)) "Savings Accounts"."No." where ("Product Category"=filter("Deposit Contribution"))
                            else if ("Guarantor Type"=const(Collateral)) Members."No." where (Status=const(Active))
                            else if ("Guarantor Type"=filter(Lien)) "Savings Accounts"."No." where ("Lien Placed"=filter(<>0));

            trigger OnValidate()
            var
                LoanGuara: Record "Loan Guarantors and Security";
                BalsGuara: Decimal;
            begin

                GenSetUp.Get;

                //Check if defaulter
                if RecSavings.Get("Savings Account No./Member No.") then begin
                  RecLoans.Reset;
                  RecLoans.SetRange(RecLoans."Member No.",RecSavings."Member No.");
                  RecLoans.SetFilter(RecLoans."Outstanding Balance",'>0');
                  RecLoans.SetFilter(RecLoans."Loans Category-SASRA",'<>%1&<>%2',RecLoans."loans category-sasra"::Perfoming,RecLoans."loans category-sasra"::Watch);
                  if RecLoans.Find('-') then begin
                    Error('Member is a defaulter');
                  end;
                end;

                "Self Guarantee":=false;
                SelfGuaranteedA:=0;
                Date:=Today;

                //Set Member Guaranteed
                if LoansR.Get("Loan No") then begin
                   "Member Guaranteed":=LoansR."Member No.";
                  "Loanee Name":=LoansR."Member Name";
                end;

                if "Guarantor Type"="guarantor type"::Guarantor then begin

                //Evaluate guarantor basic info
                if Cust.Get("Savings Account No./Member No.") then begin
                   if Cust.Status<>Cust.Status::Active then
                      Error('Member No. %1 is not an Active Member',Cust."No.");
                   if Employer.Get(Cust."Employer Code") then begin
                     if Employer."Internal Staff Employer"=true then
                       Error(Text001);


                   end;
                   Cust.CalcFields(Cust."Balance (LCY)");
                    Name:=Cust.Name;
                    "Staff/Payroll No." := Cust."Payroll/Staff No./Farm No.";
                   // "Loan Balance":=Cust."Balance (LCY)";
                   "Deposits/Shares":=Cust."Balance (LCY)";
                   "Amount Guaranteed":=Cust."Balance (LCY)";
                   "ID No.":=Cust."ID No.";
                    "Member No":=Cust."Member No.";
                    Name:=Cust.Name;

                //Check if self gauarantee
                Loans.Reset;
                Loans.SetRange(Loans."Member No.",Cust."Member No.");
                Loans.SetRange(Loans."Self Guarantee",true);
                Loans.SetFilter(Loans."Outstanding Balance",'>0');
                if Loans.Find('-') then begin

                  Loans.CalcFields("Outstanding Balance");
                  Error(Text005,Loans."Outstanding Balance");
                  Loans.CalcSums(Loans."Approved Amount");

                  if Loans."Approved Amount">=GenSetUp."Self Guarantee %"*"Deposits/Shares"*0.01 then
                     Error(Text002,Loans."Approved Amount","Deposits/Shares")
                  else
                     "Amount Guaranteed":=(GenSetUp."Self Guarantee %"*"Deposits/Shares"*0.01)-Loans."Approved Amount";
                  end;
                end;


                LoanGuar.Reset;
                LoanGuar.SetRange("Savings Account No./Member No.","Savings Account No./Member No.");
                LoanGuar.SetFilter("Outstanding Balance",'>0');
                if LoanGuar.Find('-') then begin
                  LoanGuar.CalcSums("Amount Guaranteed");
                  TotalGuaranteed:=LoanGuar."Amount Guaranteed";
                  "No Of Loans Guaranteed":=LoanGuar.Count;
                  //MESSAGE('Loans gua %1 Counter %2 Loan No. %3',TotalGuaranteed,"No Of Loans Guaranteed",LoanGuar."Loan No");
                end;

                //**12092025
                if ("Deposits/Shares"*3) <  "Total Guaranteed"+"Amount Guaranteed" then
                  Error('Member has exhausted his/her 3 times deposits multiplierr');
                 "Available Shares":="Deposits/Shares"*3 -"Total Guaranteed";

                //**12092025
                  LoanGuara.Reset;
                  LoanGuara.SetRange("Savings Account No./Member No.","Savings Account No./Member No.");
                  LoanGuara.SetRange(LoanGuara."Self Guarantee",false);
                  if not LoanGuara.Find('-') then begin
                    "Available Shares":="Deposits/Shares";
                  end;

                end else if "Guarantor Type"="guarantor type"::Collateral then begin
                if Members.Get("Savings Account No./Member No.") then begin

                Name:=Members.Name;
                "Staff/Payroll No." := Members."Payroll/Staff No./Farm No.";
                "ID No.":=Members."ID No.";
                "Member No":="Savings Account No./Member No.";

                LoanGuar.Reset;
                LoanGuar.SetRange("Member No","Savings Account No./Member No.");
                LoanGuar.SetFilter("Outstanding Balance",'>0');
                if LoanGuar.Find('-') then begin
                  LoanGuar.CalcSums("Amount Guaranteed");
                  "No Of Loans Guaranteed":=LoanGuar.Count;
                  if "No Of Loans Guaranteed" > GenSetUp."Max Loans To Guarantee" then
                    Error(Text006,GenSetUp."Max Loans To Guarantee");
                end;

                end;
                end else begin
                if Cust.Get("Savings Account No./Member No.") then begin
                   if Cust.Status<>Cust.Status::Active then
                      Error('Member No. %1 is not an Active Member',Cust."No.");
                   Cust.CalcFields(Cust."Balance (LCY)");
                    Name:=Cust.Name;
                    "Staff/Payroll No." := Cust."Payroll/Staff No./Farm No.";
                   // "Loan Balance":=Cust."Balance (LCY)";
                   "Deposits/Shares":=Cust."Balance (LCY)";
                   "Amount Guaranteed":=Cust."Lien Placed";
                   "ID No.":=Cust."ID No.";
                    "Member No":=Cust."Member No.";
                    Name:=Cust.Name;

                    LoanGuar.Reset;
                    LoanGuar.SetRange("Member No","Savings Account No./Member No.");
                    LoanGuar.SetFilter("Outstanding Balance",'>0');
                    if LoanGuar.Find('-') then begin
                      LoanGuar.CalcSums("Amount Guaranteed");
                      "No Of Loans Guaranteed":=LoanGuar.Count;
                    end;

                end;
                end;

                LoanGuarantors.Reset;
                LoanGuarantors.SetRange(LoanGuarantors."Loan No","Loan No");
                if LoanGuarantors.Find('-') then begin
                repeat
                "Total Sum":="Total Sum"+LoanGuarantors."Amount Guaranteed"-xRec."Amount Guaranteed";
                //LoanGuar.CALCSUMS(LoanGuar."Amount Guaranteed");
                //MESSAGE('AmtGuar loop %1',TotG);

                until LoanGuarantors.Next=0;
                end;
            end;
        }
        field(3;Name;Text[200])
        {
            Editable = false;
        }
        field(4;"Loan Balance";Decimal)
        {
            Editable = false;
        }
        field(5;"Deposits/Shares";Decimal)
        {
            Editable = false;
        }
        field(6;"No Of Loans Guaranteed";Integer)
        {
            Editable = false;
        }
        field(7;Substituted;Boolean)
        {
            Editable = false;

            trigger OnValidate()
            begin
                Date:=Today;
            end;
        }
        field(8;Date;Date)
        {
        }
        field(9;"Shares Recovery";Boolean)
        {
        }
        field(10;"New Upload";Boolean)
        {
        }
        field(11;"Amount Guaranteed";Decimal)
        {

            trigger OnValidate()
            begin
                //Shares:=Shares*-1;
                //MESSAGE('SHARE %1',Shares);
                TotG:=0;
                Loans.Get("Loan No");
                ProductFactory.Get(Loans."Loan Product Type");
                if ProductFactory."Minimum Guarantor Deposits">0 then
                if "Amount Guaranteed" >("Deposits/Shares") then
                Error('You cannot guarantee more than your shares of %1',"Deposits/Shares");
                
                //CALCSUMS("Amount Guaranteed");
                BalanceRemaining:=0;
                
                TotG:=TotG+"Amount Guaranteed";
                //MESSAGE('AmtGuar outside loop %1',TotG);
                //MESSAGE('Tot Guar %1',TotG);
                //CALCSUMS("Amount Guaranteed");
                if Loans.Get("Loan No") then begin
                BalanceRemaining:=Loans."Approved Amount"-TotG;//LoanGuar."Amount Guaranteed";
                
                //MESSAGE('Balance not Guaranteed %1',BalanceRemaining);
                end;
                //"Percentage Guaranteed":=("Amount Guaranteed"/Loans."Approved Amount")*100;
                
                
                /*
                IF Loans.GET("Loan No") THEN
                "Percentage Guaranteed":=("Amount Guaranteed"/Loans."Approved Amount")*100;
                 */
                LoanGuarantors.Reset;
                LoanGuarantors.SetRange(LoanGuarantors."Loan No","Loan No");
                if LoanGuarantors.Find('-') then begin
                repeat
                "Total Sum":="Total Sum"+LoanGuarantors."Amount Guaranteed"-xRec."Amount Guaranteed";
                //LoanGuar.CALCSUMS(LoanGuar."Amount Guaranteed");
                //MESSAGE('AmtGuar loop %1',TotG);
                
                until LoanGuarantors.Next=0;
                end;

            end;
        }
        field(12;"Staff/Payroll No.";Code[20])
        {

            trigger OnValidate()
            begin
                Cust.Reset;
                Cust.SetRange(Cust."Payroll/Staff No./Farm No.","Staff/Payroll No.");
                Cust.SetRange(Cust."Loan Security Inclination",Cust."loan security inclination"::"Long Term Loan Security");
                if Cust.Find('-') then begin
                "Savings Account No./Member No.":=Cust."No.";
                Validate("Savings Account No./Member No.");
                end
                else begin
                "Savings Account No./Member No.":='';
                Error('Member deposits account not found.');
                end;
            end;
        }
        field(13;"Account No.";Code[20])
        {
        }
        field(14;"Self Guarantee";Boolean)
        {
        }
        field(15;"ID No.";Code[50])
        {
            Description = 'S';
        }
        field(16;"Outstanding Balance";Decimal)
        {
            CalcFormula = sum("Credit Ledger Entry".Amount where ("Loan No"=field("Loan No"),
                                                                  "Transaction Type"=filter(<>Bills)));
            FieldClass = FlowField;
        }
        field(17;"Member Guaranteed";Code[50])
        {
        }
        field(18;"Percentage Guaranteed";Decimal)
        {
        }
        field(19;"Total Guaranteed";Decimal)
        {
        }
        field(20;"Available Shares";Decimal)
        {
        }
        field(21;Signature;Blob)
        {
        }
        field(22;"Member No";Code[20])
        {
        }
        field(23;"Loan Type";Code[20])
        {
            CalcFormula = lookup(Loans."Loan Product Type" where ("Loan No."=field("Loan No")));
            FieldClass = FlowField;
        }
        field(24;"Guaranteed Balance";Decimal)
        {
        }
        field(25;"Loanee Name";Text[150])
        {
            Editable = false;
        }
        field(26;"Guarantor Type";Option)
        {
            OptionCaption = 'Guarantor,Collateral,Lien';
            OptionMembers = Guarantor,Collateral,Lien;

            trigger OnValidate()
            begin
                if "Guarantor Type"="guarantor type"::Collateral then
                  begin
                    Loans.Get("Loan No");
                    "Savings Account No./Member No.":=Loans."Member No.";
                    end;
            end;
        }
        field(27;"Collateral Reg. No.";Code[20])
        {
            TableRelation = "Securities Register"."No." where ("Account No."=field("Savings Account No./Member No."),
                                                               Status=const(Approved),
                                                               "Inward/Outward"=const("In-Store"));

            trigger OnValidate()
            begin
                if SecReg.Get("Collateral Reg. No.") then begin
                "Amount Guaranteed"  :=SecReg."Collateral Limit";
                "Collateral Value":=SecReg."Collateral Value";
                "Deposits/Shares":=SecReg."Collateral Limit";
                Name:=SecReg."Collateral Name";
                end;

                LoanGuar.Reset;
                LoanGuar.SetFilter("Outstanding Balance",'>0');
                LoanGuar.SetRange("Collateral Reg. No.","Collateral Reg. No.");
                if LoanGuar.Find('-') then begin
                  LoanGuar.CalcFields("Outstanding Balance");
                  Error(Text004,LoanGuar."Loan No",LoanGuar."Outstanding Balance");
                end;
            end;
        }
        field(28;"Collateral Value";Decimal)
        {
        }
        field(29;"SMS Sent";Boolean)
        {
        }
        field(30;"Total Sum";Decimal)
        {
        }
        field(31;"Substituted By";Code[20])
        {
            TableRelation = "Savings Accounts"."No." where ("Can Guarantee Loan"=const(true));
        }
        field(32;Substitute;Boolean)
        {
        }
        field(33;"Substitute Name";Text[200])
        {
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"Loan No","Staff/Payroll No.","Savings Account No./Member No.","Collateral Reg. No.")
        {
        }
        key(Key2;"Loan No","Savings Account No./Member No.")
        {
            Clustered = true;
            SumIndexFields = "Deposits/Shares";
        }
        key(Key3;"Total Sum")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
         if LoanApp.Get("Loan No") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text003,LoanApp.Status);
           end;
    end;

    trigger OnInsert()
    begin
         if LoanApp.Get("Loan No") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text003,LoanApp.Status);
         end;

    end;

    trigger OnModify()
    begin
         if LoanApp.Get("Loan No") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text003,LoanApp.Status);
         end;
    end;

    trigger OnRename()
    begin
         if LoanApp.Get("Loan No") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text003,LoanApp.Status);
         end;
    end;

    var
        Cust: Record "Savings Accounts";
        LoanGuarantors: Record "Loan Guarantors and Security";
        Loans: Record Loans;
        LoansR: Record Loans;
        LoansG: Integer;
        GenSetUp: Record "General Set-Up";
        SelfGuaranteedA: Decimal;
        StatusPermissions: Record "Credit Ledger Entry";
        LoanProduct: Record "Loan Charges";
        TotalGuaranteed: Decimal;
        BalanceRemaining: Decimal;
        LoanGuar: Record "Loan Guarantors and Security";
        TotG: Decimal;
        Members: Record Members;
        SecReg: Record "Securities Register";
        Employer: Record Customer;
        Text001: label 'Internal staff are not allowed to guarantee loans';
        Text002: label 'This member has self guaranteed %1 and has a balance of %2';
        LoanApp: Record Loans;
        Text003: label 'This Loan is already %1 and cannot modify';
        Text004: label 'This collateral has been used for loan no. %1 and has a outstanding balance of %2';
        LoanGs: Record "Loan Guarantors and Security";
        ProductFactory: Record "Product Factory";
        Text005: label 'This member has self guaranteed and has an outstanding balance of %1';
        Text006: label 'You can not guarantee more than %1 loans.';
        RecLoans: Record Loans;
        RecSavings: Record "Savings Accounts";
}
