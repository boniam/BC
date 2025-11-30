#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532512 "Recovery Lines"
{
    DrillDownPageID = "Loan Recovery Header List";
    LookupPageID = "Loan Recovery Header List";

    fields
    {
        field(1;"No.";Code[10])
        {
            TableRelation = "Recovery Header"."No.";
        }
        field(2;"Member No.";Code[20])
        {
            Editable = false;
            TableRelation = Members;

            trigger OnValidate()
            begin
                if Members.Get("Member No.") then
                  Name:=Members.Name
                else
                  Name:='';
            end;
        }
        field(3;Name;Text[50])
        {
            Editable = false;
        }
        field(4;"Loan No.";Code[20])
        {
            TableRelation = Loans where ("Member No."=field("Member No."));

            trigger OnValidate()
            begin
                if Loans.Get("Loan No.") then begin
                  Loans.CalcFields(Loans."Outstanding Balance",Loans."Outstanding Interest","Outstanding Bills");
                  "Outsatnding Interest":=Loans."Outstanding Interest";
                  "Outstanding Balance":=Loans."Outstanding Balance";
                  "Outstanding Bills":=Loans."Outstanding Bills";



                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.","Member No.");
                SavingsAccounts.SetRange(SavingsAccounts."Product Category",SavingsAccounts."product category"::"Deposit Contribution");
                if SavingsAccounts.Find('-') then begin
                  SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                  "Member Deposits":=SavingsAccounts."Balance (LCY)";
                  end;

                 end else begin
                   "Member Deposits":=0;
                   "Outsatnding Interest":=0;
                   "Outstanding Balance":=0;
                   end;
            end;
        }
        field(5;"Date Entered";Date)
        {
            Editable = false;
        }
        field(6;"Entered By";Code[50])
        {
            Editable = false;
        }
        field(8;"Outstanding Balance";Decimal)
        {
            Editable = false;
        }
        field(9;"Outsatnding Interest";Decimal)
        {
            Editable = false;
        }
        field(12;Recovered;Boolean)
        {
            Editable = false;
        }
        field(13;"Posting Date";Date)
        {
            Editable = false;
        }
        field(14;"Distributed Amount";Decimal)
        {

            trigger OnValidate()
            begin
                "Distributed Amount":="Interest Paid"+"Principle paid";
            end;
        }
        field(15;"Interest Paid";Decimal)
        {

            trigger OnValidate()
            begin
                if "Interest Paid">"Outsatnding Interest" then
                  if not Confirm('This amount will over pay interest,Do you wish to continue?') then
                    Error('Terminated');
                Validate("Distributed Amount")
            end;
        }
        field(16;"Principle paid";Decimal)
        {

            trigger OnValidate()
            begin
                if "Principle paid">"Outstanding Balance" then
                  if not Confirm('This amount will over pay Loan,Do you wish to continue?') then
                    Error('Terminated');
                Validate("Distributed Amount");
            end;
        }
        field(17;"Member Deposits";Decimal)
        {
            Editable = false;
        }
        field(18;"Outstanding Bills";Decimal)
        {
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"No.","Member No.","Loan No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        CreditNosSeries: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Members: Record Members;
        Loans: Record Loans;
        SavingsAccounts: Record "Savings Accounts";
        LoanAmount: Decimal;
        InterestAmount: Decimal;
}
