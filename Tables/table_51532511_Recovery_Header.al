#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532511 "Recovery Header"
{
    DrillDownPageID = "Loan Recovery Header List";
    LookupPageID = "Loan Recovery Header List";

    fields
    {
        field(1;"No.";Code[10])
        {
            Editable = false;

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

                // Loans.RESET;
                // Loans.SETRANGE(Loans."Member No.","Member No.");
                // IF Loans.FIND('-') THEN
                //  BEGIN
                //    Loans.CALCFIELDS("Outstanding Balance","Outstanding Interest");
                //    IF (Loans."Outstanding Balance"+Loans."Outstanding Interest")
                //    END ELSE
                //    BEGIN
                //      END;
                Validate("Recovery Type");
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.","Member No.");
                SavingsAccounts.SetRange(SavingsAccounts."Product Category",SavingsAccounts."product category"::"Deposit Contribution");
                if SavingsAccounts.Find('-') then begin
                  SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                  "Member Deposits":=SavingsAccounts."Balance (LCY)";
                 end else begin
                   "Member Deposits":=0;
                   end;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.","Member No.");
                SavingsAccounts.SetRange(SavingsAccounts."Product Category",SavingsAccounts."product category"::" ");
                SavingsAccounts.SetRange("Loan Disbursement Account",true);
                if SavingsAccounts.Find('-') then begin
                  ProductFactory.Get(SavingsAccounts."Product Type");
                  //SavingsAccounts.CALCFIELDS(SavingsAccounts."Balance (LCY)");
                  SavingsAccounts.CalcFields(SavingsAccounts.Balance,SavingsAccounts."Uncleared Cheques",SavingsAccounts."Authorised Over Draft",SavingsAccounts."Lien Placed");
                  "Savings Balance":=(SavingsAccounts.Balance+SavingsAccounts."Authorised Over Draft") - (ProductFactory."Minimum Balance"+SavingsAccounts."Uncleared Cheques"+SavingsAccounts."Lien Placed");;
                  "Savings Account No.":=SavingsAccounts."No.";
                 end else begin
                   "Savings Balance":=0;
                   end;
            end;
        }
        field(3;Name;Text[50])
        {
        }
        field(5;"Date Entered";Date)
        {
            Editable = false;
        }
        field(6;"Entered By";Code[50])
        {
            Editable = false;
        }
        field(7;Status;Option)
        {
            Editable = false;
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(10;"Member Deposits";Decimal)
        {
            Editable = false;
        }
        field(11;"No. Series";Code[20])
        {
        }
        field(12;Recovered;Boolean)
        {
            Editable = false;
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
                // "Outsatnding Interest":=0;
                // "Outstanding Balance":=0;
                //
                // IF "Recovery Type"="Recovery Type"::All THEN BEGIN
                // Loans.RESET;
                // Loans.SETRANGE("Member No.","Member No.");
                // IF Loans.FIND('-') THEN BEGIN
                //  REPEAT
                //   // IF Loans."Loan Span"<>Loans."Loan Span"::" " THEN BEGIN
                //
                //    Loans.CALCFIELDS("Outstanding Balance","Outstanding Interest");
                //    "Outsatnding Interest":="Outsatnding Interest"+Loans."Outstanding Interest";
                //    "Outstanding Balance":="Outstanding Balance"+Loans."Outstanding Balance";
                //   // END;
                //    UNTIL Loans.NEXT=0;
                //    SavingsAccounts.RESET;
                // SavingsAccounts.SETRANGE(SavingsAccounts."Member No.","Member No.");
                // SavingsAccounts.SETRANGE(SavingsAccounts."Product Category",SavingsAccounts."Product Category"::"Deposit Contribution");
                // IF SavingsAccounts.FIND('-') THEN BEGIN
                //  SavingsAccounts.CALCFIELDS(SavingsAccounts."Balance (LCY)");
                //  "Member Deposits":=SavingsAccounts."Balance (LCY)";
                //  END;
                //  END ELSE BEGIN
                //  "Outsatnding Interest":=0;
                //  "Outstanding Balance":=0;
                //  "Member Deposits":=0;
                //  END;
                //  END;
            end;
        }
        field(15;"Amount To Recover";Decimal)
        {

            trigger OnValidate()
            begin
                TestField("Member No.");
                if "Amount To Recover">"Savings Balance" then
                  Error('The total amount to be recoved must not be greater than %1',"Savings Balance");
            end;
        }
        field(16;"Savings Account No.";Code[20])
        {
            Editable = false;
            TableRelation = "Savings Accounts"."No." where ("Member No."=field("Member No."),
                                                            "Loan Disbursement Account"=filter(true));
        }
        field(17;"Savings Balance";Decimal)
        {
            Editable = false;
        }
        field(18;"Approval Date";Date)
        {
            Editable = false;
        }
        field(19;"Approved  By";Code[50])
        {
            Editable = false;
        }
        field(20;"Distributed Amount";Decimal)
        {
            CalcFormula = sum("Recovery Lines"."Distributed Amount" where ("No."=field("No."),
                                                                           "Member No."=field("Member No.")));
            Editable = false;
            FieldClass = FlowField;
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
        ProductFactory: Record "Product Factory";
}
