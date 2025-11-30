#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532519 "Loan Mandatory Requirements"
{

    fields
    {
        field(1;"Entry No.";Integer)
        {
        }
        field(2;"Loan No.";Code[20])
        {
        }
        field(3;"Mandatory Requirement";Option)
        {
            OptionCaption = ' ,Salary,Business Income,Member Deposits,Collateral or Guarantors';
            OptionMembers = " ",Salary,"Business Income","Member Deposits","Collateral or Guarantors";
        }
        field(4;"Provided ?";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Entry No.")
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

    trigger OnInsert()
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
        Text001: label 'The loan is already %1 and cannot modify';
}
