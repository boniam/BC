#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532510 "Prod. Appraisal Salary Set-up"
{
    DrillDownPageID = "Appraisal Salary Set-up";
    LookupPageID = "Appraisal Salary Set-up";

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
            TableRelation = "Appraisal Salary Set-up".Code;

            trigger OnValidate()
            begin
                if AppraisalSalarySetup.Get(Code) then
                  begin
                    Description:=AppraisalSalarySetup.Description;
                    Type:=AppraisalSalarySetup.Type;
                    "Amount Calculation Method":=AppraisalSalarySetup."Amount Calculation Method";
                    "Rate Per unit":=AppraisalSalarySetup."Rate Per unit";
                    end;
            end;
        }
        field(2;Description;Text[30])
        {
        }
        field(3;Type;Option)
        {
            OptionCaption = ' ,Earnings,Deductions,Basic,Other Allowances,Cleared Effects,Voluntary Deductions,Gross Pay,Net Pay,Bonus';
            OptionMembers = " ",Earnings,Deductions,Basic,"Other Allowances","Cleared Effects","Voluntary Deductions","Gross Pay","Net Pay",Bonus;
        }
        field(4;"Amount Calculation Method";Option)
        {
            OptionCaption = 'General,Based On Rate';
            OptionMembers = General,"Based On Rate";
        }
        field(5;"Rate Per unit";Decimal)
        {
        }
        field(6;"Product ID";Code[10])
        {
            TableRelation = "Product Factory"."Product ID";
        }
        field(7;"Multiplier Qualification";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Code","Product ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        AppraisalSalarySetup: Record "Appraisal Salary Set-up";
}
