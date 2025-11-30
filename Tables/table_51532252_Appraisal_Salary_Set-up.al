#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532252 "Appraisal Salary Set-up"
{
    DrillDownPageID = "Appraisal Salary Set-up";
    LookupPageID = "Appraisal Salary Set-up";

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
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
        field(6;"Loan Product Type";Code[20])
        {
            TableRelation = "Product Factory"."Product ID";
        }
        field(7;"Multiplier Qualification";Decimal)
        {
        }
        field(8;"Income Type";Code[20])
        {
            TableRelation = "Credit Product Categories".Code;
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
