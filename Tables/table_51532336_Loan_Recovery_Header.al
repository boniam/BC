#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532336 "Loan Recovery Header"
{
    DrillDownPageID = "Loan Recovery Header List";
    LookupPageID = "Loan Recovery Header List";

    fields
    {
        field(1;"No.";Code[10])
        {

            trigger OnValidate()
            begin
                if xRec."No." <> xRec."No." then begin
                  CreditNosSeries.Get;
                  NoSeriesMgt.TestManual(CreditNosSeries."Loan Recovery");
                  "No. Series" := '';
                end;
            end;
        }
        field(2;"Member No.";Code[20])
        {
            TableRelation = Members;

            trigger OnValidate()
            begin
                if Members.Get("Member No.") then
                  Name:=Members.Name
                else
                  Name:='';

                Validate("Recovery Type");
            end;
        }
        field(3;Name;Text[50])
        {
        }
        field(4;"Loan No.";Code[20])
        {
            TableRelation = Loans where ("Member No."=field("Member No."));

            trigger OnValidate()
            begin
                if Loans.Get("Loan No.") then begin
                  Loans.CalcFields(Loans."Outstanding Balance",Loans."Outstanding Interest");
                  "Outsatnding Interest":=Loans."Outstanding Interest";
                  "Outstanding Balance":=Loans."Outstanding Balance";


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
        }
        field(6;"Entered By";Code[50])
        {
        }
        field(7;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(8;"Outstanding Balance";Decimal)
        {
        }
        field(9;"Outsatnding Interest";Decimal)
        {
        }
        field(10;"Member Deposits";Decimal)
        {
        }
        field(11;"No. Series";Code[20])
        {
        }
        field(12;Recovered;Boolean)
        {
        }
        field(13;"Posting Date";Date)
        {
        }
        field(14;"Recovery Type";Option)
        {
            OptionCaption = ' ,Single,All';
            OptionMembers = " ",Single,All;

            trigger OnValidate()
            begin
                "Outsatnding Interest":=0;
                "Outstanding Balance":=0;

                if "Recovery Type"="recovery type"::All then begin
                Loans.Reset;
                Loans.SetRange("Member No.","Member No.");
                if Loans.Find('-') then begin
                  repeat
                   // IF Loans."Loan Span"<>Loans."Loan Span"::" " THEN BEGIN

                    Loans.CalcFields("Outstanding Balance","Outstanding Interest");
                    "Outsatnding Interest":="Outsatnding Interest"+Loans."Outstanding Interest";
                    "Outstanding Balance":="Outstanding Balance"+Loans."Outstanding Balance";
                   // END;
                    until Loans.Next=0;
                    SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.","Member No.");
                SavingsAccounts.SetRange(SavingsAccounts."Product Category",SavingsAccounts."product category"::"Deposit Contribution");
                if SavingsAccounts.Find('-') then begin
                  SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                  "Member Deposits":=SavingsAccounts."Balance (LCY)";
                  end;
                  end else begin
                  "Outsatnding Interest":=0;
                  "Outstanding Balance":=0;
                  "Member Deposits":=0;
                  end;
                  end;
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
          CreditNosSeries.Get;
          CreditNosSeries.TestField(CreditNosSeries."Loan Recovery");
          NoSeriesMgt.InitSeries(CreditNosSeries."Loan Recovery",xRec."No. Series",0D,"No.","No. Series");

        end;
        "Entered By":=UserId;
        "Date Entered":=Today;
    end;

    var
        CreditNosSeries: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Members: Record Members;
        Loans: Record Loans;
        SavingsAccounts: Record "Savings Accounts";
        LoanAmount: Decimal;
        InterestAmount: Decimal;
}
