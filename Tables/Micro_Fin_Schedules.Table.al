#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532526 Micro_Fin_Schedules
{

    fields
    {
        field(1;"No.";Code[10])
        {
            Editable = false;
        }
        field(2;"Transction Type";Option)
        {
            Enabled = false;
            OptionCaption = 'Savings,Repayment,Interest Paid,Registration Paid,Insurance ,Penalty';
            OptionMembers = Savings,Repayment,"Interest Paid","Registration Paid","Insurance ",Penalty;

            trigger OnValidate()
            begin
                  //IF "Transction Type"="Transction Type"::Savings THEN

                  //Savings,Repayment,Interest Paid
            end;
        }
        field(3;"Account Type";Option)
        {
            Enabled = false;
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(4;"Account Number";Code[20])
        {
            Editable = false;
            TableRelation = Members."No.";

            trigger OnValidate()
            begin
                Vend.Reset;
                Vend.SetRange(Vend."No.","Account Number");
                if Vend.Find('-') then begin
                Vend.CalcFields(Vend."Balance (LCY)");

                "Account Name":=Vend.Name;
                 "Group Code":=Vend."Group Account No";
                 Savings:=Vend."Balance (LCY)";
                end;
            end;
        }
        field(5;"Account Name";Text[150])
        {
            Editable = false;
        }
        field(6;Amount;Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                RunningBAL:=0;
                RunningBAL:=Amount;
                Trans.Reset;
                Trans.SetRange(Trans."No.","No.");
                if Trans.Find('-') then begin
                //IF Trans."Savings/Loan Rep"=Trans."Savings/Loan Rep"::"Loan Repayment" THEN BEGIN
                if "Expected Penalty Charge">0 then begin
                if RunningBAL>0 then begin
                if RunningBAL>"Expected Penalty Charge" then
                  "Penalty Amount":="Expected Penalty Charge"
                  else
                   "Penalty Amount":=RunningBAL;
                end;
                RunningBAL:=RunningBAL- "Penalty Amount";
                end;
                if "Expected Interest">0 then begin
                if RunningBAL>0 then begin
                if RunningBAL>"Expected Interest" then
                  "Interest Amount":="Expected Interest"
                  else
                  "Interest Amount":=RunningBAL;
                end;
                RunningBAL:=RunningBAL- "Interest Amount";
                end;

                if RunningBAL>0 then
                "Principle Amount":=RunningBAL;

                end;
            end;
        }
        field(7;"Loan No.";Code[20])
        {
            TableRelation = Loans;

            trigger OnValidate()
            begin

                LoanApp.Reset;
                LoanApp.SetRange(LoanApp."Loan No.","Loan No.");
                if LoanApp.Find('-') then begin
                "Expected Principle Amount":=LoanApp.Repayment;
                //"Expected Interest":=LoanApp.Lint;
                end;
            end;
        }
        field(8;"G/L Account";Code[20])
        {
            Enabled = false;
            TableRelation = "G/L Account"."No.";
        }
        field(9;"Group Code";Code[20])
        {

            trigger OnValidate()
            begin
                            if "Group Code"<>'' then
                            memb.Get("Group Code");
                            "Group Name":=memb.Name;
            end;
        }
        field(10;"Expected Principle Amount";Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin

                    //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");

                       //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
                CalcAmount;
            end;
        }
        field(11;"Expected Interest";Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                    //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");

                //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
                CalcAmount;
            end;
        }
        field(12;"Interest Amount";Decimal)
        {
        }
        field(13;"Principle Amount";Decimal)
        {

            trigger OnValidate()
            begin
                    //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");

                       //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
            end;
        }
        field(14;Savings;Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                /*
                RunningBAL:=0;
                RunningBAL:=Amount-Savings;
                IF "Expected MF Insurance">0 THEN BEGIN
                IF RunningBAL>0 THEN BEGIN
                IF RunningBAL>"Expected MF Insurance" THEN
                  "MF Insurance Amount":="Expected MF Insurance"
                  ELSE
                   "MF Insurance Amount":=RunningBAL;
                END;
                RunningBAL:=RunningBAL- "MF Insurance Amount";
                END;
                IF "Expected Appraisal">0 THEN BEGIN
                IF RunningBAL>0 THEN BEGIN
                IF RunningBAL>"Expected Appraisal" THEN
                  "Appraisal Amount":="Expected Appraisal"
                  ELSE
                   "Appraisal Amount":=RunningBAL;
                END;
                RunningBAL:=RunningBAL- "Appraisal Amount";
                END;
                
                IF "Expected Penalty Charge">0 THEN BEGIN
                IF RunningBAL>0 THEN BEGIN
                IF RunningBAL>"Expected Penalty Charge" THEN
                  "Penalty Amount":="Expected Penalty Charge"
                  ELSE
                   "Penalty Amount":=RunningBAL;
                END;
                RunningBAL:=RunningBAL- "Penalty Amount";
                END;
                
                IF "Expected Interest">0 THEN BEGIN
                IF RunningBAL>0 THEN BEGIN
                IF RunningBAL>"Expected Interest" THEN
                  "Interest Amount":="Expected Interest"
                  ELSE
                  "Interest Amount":=RunningBAL;
                END;
                RunningBAL:=RunningBAL- "Interest Amount";
                END;
                
                
                IF "Expected Principle Amount">0 THEN BEGIN
                IF RunningBAL>0 THEN BEGIN
                 "Principle Amount":=RunningBAL
                END;
                END;
                
                
                
                IF Amount>("Expected Principle Amount"+"Expected Interest"+"Expected Penalty Charge") THEN BEGIN
                "Interest Amount":="Expected Interest";
                "Principle Amount":="Expected Principle Amount";
                "Penalty Amount":="Expected Penalty Charge";
                Savings:=Amount-("Expected Principle Amount"+"Expected Interest"+"Expected Penalty Charge");
                END;
                IF Amount<("Expected Principle Amount"+"Expected Interest"+"Expected Penalty Charge") THEN BEGIN
                IF Amount<"Expected Penalty Charge" THEN
                   "Penalty Amount":=Amount
                ELSE IF Amount>("Expected Penalty Charge"+"Expected Interest") THEN
                
                IF Amount<"Expected Interest" THEN
                   "Interest Amount":=Amount
                ELSE BEGIN
                "Interest Amount":="Expected Interest";
                "Principle Amount":=Amount-"Expected Interest";
                 "Expected Principal":="Expected Principle Amount"-"Expected Interest";
                END;
                END;
                */

            end;
        }
        field(15;"Expected Penalty Charge";Decimal)
        {

            trigger OnValidate()
            begin
                    //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");
                //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
                CalcAmount;
            end;
        }
        field(16;"Penalty Amount";Decimal)
        {
            Editable = false;
        }
        field(17;"Expected MF Insurance Amount";Decimal)
        {
        }
        field(18;"MF Insurance Amount";Decimal)
        {
        }
        field(21;"Deposit Savings";Decimal)
        {

            trigger OnValidate()
            begin
                    //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");

                //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
                CalcAmount;
                Savings:=Savings+"Deposit Savings";
            end;
        }
        field(23;"Registration Fee";Decimal)
        {

            trigger OnValidate()
            begin
                   //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");

                //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
                CalcAmount;
            end;
        }
        field(26;"Outstanding Balance";Decimal)
        {
        }
        field(30;"Shares Capital";Decimal)
        {

            trigger OnValidate()
            begin
                    //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");
                //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
                CalcAmount;
            end;
        }
        field(33;"Branch Code";Code[20])
        {
        }
        field(35;"Group Name";Code[30])
        {
        }
        field(42;"Document Date";Date)
        {
        }
        field(43;"Date Banked";Date)
        {
        }
        field(44;"Branch/Agent";Code[50])
        {
        }
        field(45;"Withdrawable Savings";Decimal)
        {

            trigger OnValidate()
            begin
                    //CALCFIELDS("Expected Penalty Charge","Expected Principle Amount","Expected Interest");
                //Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
                CalcAmount;
            end;
        }
    }

    keys
    {
        key(Key1;"No.","Account Number")
        {
            Clustered = true;
            SumIndexFields = Amount,"Interest Amount";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
         Trans.Reset;
         if Trans.Get("No.") then
         if  Trans.Posted=true then
         Error('Cannot delete a posted transaction');
    end;

    trigger OnInsert()
    begin
         Trans.Reset;
         if Trans.Get("No.") then
         if  Trans.Posted=true then
         Error('Cannot modify a posted transaction');
    end;

    trigger OnModify()
    begin
        Trans.Reset;
         if Trans.Get("No.") then
         if  Trans.Posted=true then
         Error('Cannot modify a posted transaction');
    end;

    trigger OnRename()
    begin
         Trans.Reset;
         if Trans.Get("No.") then
         if  Trans.Posted=true then
         Error('Cannot modify a posted transaction');
    end;

    var
        Vend: Record "Savings Accounts";
        GL: Record "G/L Account";
        RunningBAL: Decimal;
        LoanApp: Record Loans;
        Trans: Record Micro_Fin_Transactions;
        GroupTransactions: Record "Group Transactions";
        memb: Record Members;


    procedure CalcAmount()
    begin
        Amount:="Shares Capital"+"Deposit Savings"+"Expected Penalty Charge"+"Expected Interest"+"Registration Fee"+"Withdrawable Savings";
    end;
}
