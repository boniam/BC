#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532235 "Loan Required Documents"
{

    fields
    {
        field(1;"Entry No.";Integer)
        {
        }
        field(2;"Document Type";Option)
        {
            OptionCaption = ' ,Savings,Loans';
            OptionMembers = " ",Savings,Loans;
        }
        field(3;"Document No.";Code[10])
        {
            TableRelation = "Application Document Setup" where ("Document Type"=const(Loan));

            trigger OnValidate()
            var
                ApplicationDocumentSetup: Record "Application Document Setup";
            begin
            end;
        }
        field(4;Description;Text[250])
        {
            Editable = false;
        }
        field(5;"Single Party/Multiple";Option)
        {
            OptionCaption = 'Single,Multiple,Business';
            OptionMembers = Single,Multiple,Business;
        }
        field(6;"Product ID";Code[20])
        {
            TableRelation = "Product Factory";
        }
        field(7;"Product Name";Text[100])
        {
        }
        field(8;"Loan No.";Code[20])
        {
        }
        field(9;"Provided ?";Option)
        {
            OptionCaption = ' ,No,Yes,Waived';
            OptionMembers = " ",No,Yes,Waived;
        }
        field(10;"License Expiry Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;"Entry No.","Loan No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
        end;
    end;

    trigger OnModify()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
        end;
    end;

    trigger OnRename()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
        end;
    end;

    var
        LoanApp: Record Loans;
        Text001: label 'This loan cannot be modified since it is %1';
}
