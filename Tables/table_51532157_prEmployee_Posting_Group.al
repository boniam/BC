#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532157 "prEmployee Posting Group"
{
    DataCaptionFields = "Code", Description;
    DrillDownPageID = "prEmployee Posting Group";
    LookupPageID = "prEmployee Posting Group";

    fields
    {
        field(1; "Code"; Code[50])
        {
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
        }
        field(3; "Salary Account"; Code[100])
        {
            TableRelation = "G/L Account";
        }
        field(4; "Income Tax Account"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(5; "SSF Employer Account"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(6; "SSF Employee Account"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(7; "Net Salary Payable"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(8; "Operating Overtime"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(9; "Tax Relief"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(10; "Employee Provident Fund Acc."; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(11; "Pay Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "PR Payroll Periods"."Date Opened";
        }
        field(12; "Pension Employer Acc"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(13; "Pension Employee Acc"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(14; "Earnings and deductions"; Code[50])
        {
        }
        field(15; "Staff Benevolent"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(16; SalaryExpenseAC; Code[100])
        {
            TableRelation = "G/L Account";
        }
        field(17; DirectorsFeeGL; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(18; StaffGratuity; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(19; "NHIF Employee Account"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(20; "Payroll Code"; Code[20])
        {
            TableRelation = "prPayroll Type";
        }
        //TODO  field(21;"Payslip Report";Integer)
        // {
        //     TableRelation = Object.ID where (Type=const(Report));
        // }
        field(22; "Tax Code"; Code[20])
        {
            TableRelation = "prTax Law".Code where(Blocked = filter(false));
        }
        field(23; "Employment Tax Debit"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(24; "Employment Tax Credit"; Code[50])
        {
            TableRelation = "G/L Account";
        }
        field(25; "FOSA Transfer Charges"; Decimal)
        {
        }
        field(26; "FOSA Transfer Charges G/L"; Code[50])
        {
            TableRelation = "G/L Account"."No." where("Direct Posting" = const(true));
        }
        field(27; "Excise Duty"; Decimal)
        {
        }
        field(28; "Excise Duty G/L"; Code[50])
        {
            TableRelation = "G/L Account"."No." where("Direct Posting" = const(true));
        }
        field(50090; "H Levy Employer Acc"; Code[100])
        {
            TableRelation = "G/L Account";
        }
        field(50091; "H Levy Employee Acc"; Code[100])
        {
            TableRelation = "G/L Account";
        }
        field(50092; "H EMPLOYER ACC"; Code[100])
        {
            TableRelation = "G/L Account";
        }
        field(50093; "H EMPLOYEE ACC"; Code[100])
        {
            TableRelation = "G/L Account";
        }
        field(50095; "Payslip Report"; Integer)
        {

        }
        field(50094; "Excise Duty Vendor"; Code[30])
        {
            TableRelation = Vendor;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Earnings and deductions")
        {
        }
    }

    fieldgroups
    {
    }
}
