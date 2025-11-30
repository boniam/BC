#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532251 "Appraisal Salary Details"
{
    DrillDownPageID = "Loan Disbursement Lines";
    LookupPageID = "Loan Disbursement Lines";

    fields
    {
        field(1;"Client Code";Code[20])
        {
        }
        field(2;"Code";Code[20])
        {
            NotBlank = true;
            TableRelation = "Appraisal Salary Set-up";

            trigger OnValidate()
            begin
                if "SalarySet-up".Get(Code) then begin
                Description:="SalarySet-up".Description;
                Type:="SalarySet-up".Type;
                end;
            end;
        }
        field(3;Description;Text[30])
        {
        }
        field(4;Type;Option)
        {
            OptionCaption = ' ,Earnings,Deductions,Basic,Other Allowances,Cleared Effects,Voluntary Deductions,Gross Pay,Net Pay,Bonus';
            OptionMembers = " ",Earnings,Deductions,Basic,"Other Allowances","Cleared Effects","Voluntary Deductions","Gross Pay","Net Pay",Bonus;
        }
        field(5;Amount;Decimal)
        {

            trigger OnValidate()
            begin
                if (Type=Type::"Net Pay") or (Type=Type::"Gross Pay") then
                  Error(Text002);

                if Type=Type::Basic then begin
                 ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Net Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount+Amount-xRec.Amount;
                    ApprDetails.Modify;
                  end;
                  ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Gross Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount+Amount-xRec.Amount;
                    ApprDetails.Modify;
                  end;
                end else if Type=Type::"Cleared Effects" then begin
                  ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Net Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount+Amount-xRec.Amount;
                    ApprDetails.Modify;
                  end;
                  //Type::

                end else if Type=Type::Deductions then begin
                  ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Net Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount-Amount+xRec.Amount;
                    ApprDetails.Modify;
                  end;

                end else if Type=Type::Earnings then begin
                  ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Net Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount+Amount-xRec.Amount;
                    ApprDetails.Modify;
                  end;
                  ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Gross Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount+Amount-xRec.Amount;
                    ApprDetails.Modify;
                  end;
                end else if Type=Type::"Other Allowances" then begin
                  ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Net Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount+Amount-xRec.Amount;
                    ApprDetails.Modify;
                  end;
                  ApprDetails.Reset;
                  ApprDetails.SetRange(Type, Type::"Gross Pay");
                  ApprDetails.SetRange("Loan No","Loan No");
                  if ApprDetails.Find('-') then begin
                    ApprDetails.Amount:=ApprDetails.Amount+Amount-xRec.Amount;
                    ApprDetails.Modify;
                  end;
                end;

            end;
        }
        field(6;"Loan No";Code[20])
        {
            TableRelation = Loans;

            trigger OnValidate()
            begin
                if LoanApp.Get("Loan No") then
                    "Client Code":=LoanApp."Member No.";
            end;
        }
        field(7;"Amount Calculation Method";Option)
        {
            OptionCaption = 'General,Based On Rate';
            OptionMembers = General,"Based On Rate";

            trigger OnValidate()
            begin
                Amount:=0;
            end;
        }
        field(8;"Rate Per unit";Decimal)
        {

            trigger OnValidate()
            begin
                TestField("Amount Calculation Method");
            end;
        }
        field(9;"No Of Units";Decimal)
        {

            trigger OnValidate()
            begin
                TestField("Amount Calculation Method");
                TestField("Rate Per unit");
                Amount:="Rate Per unit"*"No Of Units";
            end;
        }
        field(10;"Multiplier Qualification";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Loan No","Client Code","Code")
        {
            Clustered = true;
        }
        key(Key2;"Code","Client Code",Type)
        {
            SumIndexFields = Amount;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    var
        Text001: label 'Loan is already %1 thus cannot modify';
    begin
        if LoanApp.Get("Loan No") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
        end;
    end;

    var
        "SalarySet-up": Record "Appraisal Salary Set-up";
        LoanApp: Record Loans;
        Text002: label 'Do not capture anything here';
        ApprDetails: Record "Appraisal Salary Details";
}
